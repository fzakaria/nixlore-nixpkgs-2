From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reindeer: init at unstable-2023-05-18
Date: Thu, 18 May 2023 20:21:22 +0000
Message-ID: <232699.rc1198267644@nixpkgs.nixlore.dev>
In-Reply-To: <232699.patch.faf9b69f8dd4@nixpkgs.nixlore.dev>
References: <232699@nixpkgs.nixlore.dev> <232699.patch.faf9b69f8dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232699#discussion_r1198267644
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/reindeer/default.nix b/pkgs/development/tools/reindeer/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +
> +  doCheck = false;

please add a comment explaining why
