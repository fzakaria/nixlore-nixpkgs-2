From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbox: deduplicate drf-nested-routers django4 patches
Date: Mon, 25 Sep 2023 21:06:30 +0000
Message-ID: <257315.rc1336389372@nixpkgs.nixlore.dev>
In-Reply-To: <257315.patch.f6a3503e683c@nixpkgs.nixlore.dev>
References: <257315@nixpkgs.nixlore.dev> <257315.patch.f6a3503e683c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257315#discussion_r1336389372
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/peering-manager/default.nix b/pkgs/servers/web-apps/peering-manager/default.nix
> @@ -44,7 +20,7 @@ in py.pkgs.buildPythonApplication rec {
>  
>    format = "other";
>  
> -  propagatedBuildInputs = with py.pkgs; [

The `py → python` change is unrelated to that commit, can we separate it perhaps?
