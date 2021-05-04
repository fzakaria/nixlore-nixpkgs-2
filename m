From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 1.16.0 -> 1.17.1
Date: Tue, 04 May 2021 21:30:03 +0000
Message-ID: <121705.rc626120305@nixpkgs.nixlore.dev>
In-Reply-To: <121705.rc626035862@nixpkgs.nixlore.dev>
References: <121705@nixpkgs.nixlore.dev> <121705.rc626035862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121705#discussion_r626120305
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/esphome/default.nix b/pkgs/tools/misc/esphome/default.nix
> @@ -1,36 +1,61 @@
> [...]
> +, git
> +}:
>  
> -in python.pkgs.buildPythonApplication rec {
> +python3.pkgs.buildPythonApplication rec {
>    pname = "esphome";
> -  version = "1.16.0";
> +  version = "1.17.0";

What would be the attribute to build this with another python version? If you are thinking about an override, then that is out of scope for me.
