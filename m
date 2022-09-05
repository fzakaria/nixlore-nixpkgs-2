From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] bob: init at 0.5.3
Date: Mon, 05 Sep 2022 15:59:13 +0000
Message-ID: <189832.rc963028204@nixpkgs.nixlore.dev>
In-Reply-To: <189832.patch.16f6463c6c09@nixpkgs.nixlore.dev>
References: <189832@nixpkgs.nixlore.dev> <189832.patch.16f6463c6c09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189832#discussion_r963028204
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bob/default.nix b/pkgs/development/tools/build-managers/bob/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "sha256-JG1fysCqqd/MwpNhKJwLr4cTGq4/88f9OMMapb+r3bc=";
> +  };
> +
> +  vendorSha256 = "sha256-R+zXGR5isoo76oc4lsFf9uCM0Kyi8dQiKEg4BUxtv+k=";
> +
> +  excludedPackages = ["example/server-db" "test/e2e"];
> +
> +  doCheck = false;

Please add a comment on why the tests are failing/ disabled.
