From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: matrix-registration: init 1.0.0.dev4
Date: Sun, 27 Dec 2020 13:35:35 +0000
Message-ID: <107654.rc549114118@nixpkgs.nixlore.dev>
In-Reply-To: <107654.rc549110285@nixpkgs.nixlore.dev>
References: <107654@nixpkgs.nixlore.dev> <107654.rc549110285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107654#discussion_r549114118
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-registration.nix b/nixos/modules/services/misc/matrix-registration.nix
> @@ -0,0 +1,218 @@
> [...]
> +        File containing variables to be passed to the matrix-registration service,
> +        in which secret tokens can be specified securely by defining values for
> +        <literal>REGISTRATION_SHARED_SECRET</literal>,
> +        <literal>ADMIN_SECRET</literal>
> +      '';
> +    };
> +
> +    serviceDependencies = mkOption {

Right that makes sense to me
