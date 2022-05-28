From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pridefetch: init at 1.0.0
Date: Sat, 28 May 2022 23:50:26 +0000
Message-ID: <174095.rc884190661@nixpkgs.nixlore.dev>
In-Reply-To: <174095.patch.f598554c7344@nixpkgs.nixlore.dev>
References: <174095@nixpkgs.nixlore.dev> <174095.patch.f598554c7344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174095#discussion_r884190661
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pridefetch/default.nix b/pkgs/tools/misc/pridefetch/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  inherit name version;
> +  buildInputs = [
> +    (python39.withPackages (pythonPackages: with pythonPackages; [
> +      distro
> +    ]))
> +    zip
> +  ];
> +  unpackPhase = "true";

dontUnpack = true
