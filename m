From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criu: 3.15 -> 3.17.1
Date: Fri, 05 Aug 2022 05:45:17 +0000
Message-ID: <185177.rc938462454@nixpkgs.nixlore.dev>
In-Reply-To: <185177.rc938449812@nixpkgs.nixlore.dev>
References: <185177@nixpkgs.nixlore.dev> <185177.rc938449812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185177#discussion_r938462454
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/crun/default.nix b/pkgs/applications/virtualization/crun/default.nix
> @@ -11,6 +11,7 @@
>  , yajl
>  , nixosTests
>  , criu
> +, protobufc

Unless it is a explicit (and documented) dependency of crun I don't think it should the added there. 

Oops, didn't refresh before commenting.
