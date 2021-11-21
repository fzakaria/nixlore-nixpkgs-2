From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseaudio-dlna: unstable-2017-11-01 -> unstable-2021-11-09
Date: Sun, 21 Nov 2021 19:34:13 +0000
Message-ID: <146915.rc753844280@nixpkgs.nixlore.dev>
In-Reply-To: <146915.patch.467aead38e50@nixpkgs.nixlore.dev>
References: <146915@nixpkgs.nixlore.dev> <146915.patch.467aead38e50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146915#discussion_r753844280
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pulseaudio-dlna/0001-setup.py-remove-dbus-python-from-list.patch b/pkgs/applications/audio/pulseaudio-dlna/0001-setup.py-remove-dbus-python-from-list.patch
> @@ -0,0 +1,25 @@
> [...]
> +index 61d6831..013fff3 100644
> +--- a/setup.py
> ++++ b/setup.py
> +@@ -42,7 +42,6 @@ setuptools.setup(
> +     install_requires=[
> +     'docopt',
> +     'chardet',
> +-    'dbus-python',

This seems very strange, maybe someone with more knowledge on how Python works in nixpkgs can help here.

CC @SuperSandro2000 .
