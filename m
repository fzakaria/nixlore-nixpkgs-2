From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iamb: init at 0.0.7
Date: Fri, 14 Apr 2023 14:09:16 +0000
Message-ID: <226044.rc1166888329@nixpkgs.nixlore.dev>
In-Reply-To: <226044.rc1166007109@nixpkgs.nixlore.dev>
References: <226044@nixpkgs.nixlore.dev> <226044.rc1166007109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226044#discussion_r1166888329
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/iamb/default.nix b/pkgs/applications/networking/instant-messengers/iamb/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "ulyssa";
> +    repo = "iamb";
> +    rev = "v${version}";
> +    hash = "sha256-KKr7dfFSffkFgqcREy/3RIIn5c5IxhFR7CjFJqCmqdM=";
> +  };
> +
> +  cargoHash = "sha256-/OBGRE9zualLnMh9Ikh9s9IE9b8mEmAC/H5KUids8a8=";
> +

Ofborg's [error message](https://logs.ofborg.org/?key=nixos/nixpkgs.226044&attempt_id=8999fb73-ac02-491c-aed5-252cf9fb7cdb) says it's missing `AppKit`, I have tested that adding `AppKit` fixes the build on `aarch64-darwin`
