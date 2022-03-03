From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] soundfile: Fix build on aarch64-darwin
Date: Thu, 03 Mar 2022 12:31:32 +0000
Message-ID: <161668.rc818609743@nixpkgs.nixlore.dev>
In-Reply-To: <161668.rc818039606@nixpkgs.nixlore.dev>
References: <161668@nixpkgs.nixlore.dev> <161668.rc818039606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161668#discussion_r818609743
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soundfile/aarch64-darwin.patch b/pkgs/development/python-modules/soundfile/aarch64-darwin.patch
> @@ -0,0 +1,12 @@
> [...]
> +index b275081..517ef2a 100644
> +--- a/setup.py
> ++++ b/setup.py
> +@@ -16,6 +16,7 @@ MACOSX_VERSIONS = '.'.join([
> +     'macosx_10_6_intel',
> +     'macosx_10_9_intel',
> +     'macosx_10_9_x86_64',
> ++    'macosx_11_0_arm64',

Upstream are preparing a new 0.11 release https://github.com/bastibe/python-soundfile/issues/325, which reworked `setup.py` and fixed aarch64-darwin issue.

@bastibe Do you have any interest on this patch for 0.10 branch?
