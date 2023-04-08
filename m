From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek: init at 1.3.1
Date: Sat, 08 Apr 2023 14:55:38 +0000
Message-ID: <225175.rc1161121791@nixpkgs.nixlore.dev>
In-Reply-To: <225175.rc1160967643@nixpkgs.nixlore.dev>
References: <225175@nixpkgs.nixlore.dev> <225175.rc1160967643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225175#discussion_r1161121791
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/sleek/snap/gui/sleek.desktop.patch b/pkgs/applications/office/sleek/snap/gui/sleek.desktop.patch
> @@ -0,0 +1,16 @@
> [...]
> +index ce43c15..decea7d 100755
> +--- a/snap/gui/sleek.desktop
> ++++ b/snap/gui/sleek.desktop
> +@@ -1,9 +1,9 @@
> + [Desktop Entry]
> + Name=sleek
> +-Exec=sleek %U
> ++Exec=sleek

You're right. I didn't understand what it does yesterday and made a stupid decision.
