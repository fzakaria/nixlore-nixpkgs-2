From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwncat: 0.1.0 -> 0.1.1
Date: Mon, 05 Apr 2021 17:04:00 +0000
Message-ID: <118606.rc607204700@nixpkgs.nixlore.dev>
In-Reply-To: <118606.rc607192096@nixpkgs.nixlore.dev>
References: <118606@nixpkgs.nixlore.dev> <118606.rc607192096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118606#discussion_r607204700
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pwncat/default.nix b/pkgs/tools/security/pwncat/default.nix
> @@ -5,11 +5,11 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "0sfdqphs0v3lj3vffda4w05r6sqir7qafa8lmlh0wr921wyiqwag";
> +    sha256 = "62e625e9061f037cfca7b7455a4f7db4213c1d1302e73d4c475c63f924f1805f";
>    };
>  
>    # Tests requires to start containers

`description = " TCP/UDP communication suite";` should be `description = "TCP/UDP communication suite";`.
