From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.taskwhisperer: 16 -> 20
Date: Tue, 04 Jan 2022 12:20:02 +0000
Message-ID: <153458.rc778039344@nixpkgs.nixlore.dev>
In-Reply-To: <153458.patch.ea368b3c6223@nixpkgs.nixlore.dev>
References: <153458@nixpkgs.nixlore.dev> <153458.patch.ea368b3c6223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153458#discussion_r778039344
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/taskwhisperer/fix-paths.patch b/pkgs/desktops/gnome/extensions/taskwhisperer/fix-paths.patch
> @@ -1,99 +1,99 @@
> [...]
> ++++ b/taskwhisperer-extension@infinicode.de/metadata.json
> +@@ -6,7 +6,8 @@
> +     "3.32",
> +     "3.36",
> +     "3.38",
> +-    "40"
> ++    "40",
> ++    "41"

This allows us to run the extension on the latest gnome desktop in nixpkgs, I have tested it and it works
