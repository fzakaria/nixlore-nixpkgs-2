From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] friture: fix desktop item
Date: Wed, 22 Sep 2021 12:39:26 +0000
Message-ID: <137096.rc713898416@nixpkgs.nixlore.dev>
In-Reply-To: <137096.rc713572634@nixpkgs.nixlore.dev>
References: <137096@nixpkgs.nixlore.dev> <137096.rc713572634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137096#discussion_r713898416
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/friture/default.nix b/pkgs/applications/audio/friture/default.nix
> @@ -30,12 +30,23 @@ in py.buildPythonApplication rec {
>  
>    patches = [
>      ./unlock_constraints.patch
> +    ./fix_desktop_item.patch

yes, you're right, this makes it a lot more apparent what's happening to someone just reading `default.nix`.
