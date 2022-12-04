From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-posh: 12.22.0 -> 12.25.0
Date: Sun, 04 Dec 2022 12:05:02 +0000
Message-ID: <204466.rc1038958856@nixpkgs.nixlore.dev>
In-Reply-To: <204466.rc1038957941@nixpkgs.nixlore.dev>
References: <204466@nixpkgs.nixlore.dev> <204466.rc1038957941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204466#discussion_r1038958856
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/oh-my-posh/default.nix b/pkgs/development/tools/oh-my-posh/default.nix
> @@ -1,25 +1,39 @@
> [...]
> +  version = "12.25.0";
>  
>    src = fetchFromGitHub {
>      owner = "jandedobbeleer";
>      repo = pname;
> -    rev = "v${version}";
> -    hash = "sha256-UIoMJjZrU9aDGnDx5K2SJO6lBgivMqGUDbtTfF3WfNE=";
> +    rev = "refs/tags/v${version}";

See https://discourse.nixos.org/t/why-is-the-r-ryantm-bot-using-refs-tags-in-the-version/20519
