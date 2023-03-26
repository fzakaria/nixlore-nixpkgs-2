From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Draupnir: init at 1.85.1
Date: Sun, 26 Mar 2023 06:09:26 +0000
Message-ID: <222939.rc1148483826@nixpkgs.nixlore.dev>
In-Reply-To: <222939.r1357948551@nixpkgs.nixlore.dev>
References: <222939@nixpkgs.nixlore.dev> <222939.r1357948551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222939#discussion_r1148483826
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9311,6 +9311,8 @@ with pkgs;
>  
>    mjolnir = callPackage ../servers/mjolnir { };
>  
> +  draupnir = callPackage ../servers/draupnir {};
> +

ideally, this would be sorted (in its category), but this is a lost cause by now.
