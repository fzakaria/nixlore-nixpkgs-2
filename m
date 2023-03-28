From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpbench: init at 1.2.10
Date: Tue, 28 Mar 2023 09:16:44 +0000
Message-ID: <223365.rc1150283546@nixpkgs.nixlore.dev>
In-Reply-To: <223365.patch.fd4e7f29997d@nixpkgs.nixlore.dev>
References: <223365@nixpkgs.nixlore.dev> <223365.patch.fd4e7f29997d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223365#discussion_r1150283546
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17232,6 +17232,8 @@ with pkgs;
>  
>    ansible-doctor = with python3.pkgs; toPythonApplication ansible-doctor;
>  
> +  phpbench = callPackage ../development/tools/misc/phpbench { };

If the php version needs to be overwritten, I think the better way is to do it here with `{ php = php80; }`
