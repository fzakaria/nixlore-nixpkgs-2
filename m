From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/imaginary: init
Date: Wed, 08 Feb 2023 01:48:54 +0000
Message-ID: <215222.rc1099542569@nixpkgs.nixlore.dev>
In-Reply-To: <215222.patch.78b83f65876f@nixpkgs.nixlore.dev>
References: <215222@nixpkgs.nixlore.dev> <215222.patch.78b83f65876f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215222#discussion_r1099542569
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/imaginary/default.nix b/pkgs/servers/imaginary/default.nix
> @@ -28,6 +42,6 @@ buildGoModule rec {
>      changelog = "https://github.com/h2non/${pname}/releases/tag/v${version}";
>      description = "Fast, simple, scalable, Docker-ready HTTP microservice for high-level image processing";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ urandom ];
> +    maintainers = with maintainers; [ urandom dotlambda ];

can we sort this?
```suggestion
    maintainers = with maintainers; [ dotlambda urandom ];
```
