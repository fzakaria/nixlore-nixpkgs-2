From: "booniepepper" <booniepepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dt: init at 1.2.3
Date: Tue, 08 Aug 2023 19:41:50 +0000
Message-ID: <247714.rc1287613663@nixpkgs.nixlore.dev>
In-Reply-To: <247714.rc1287450930@nixpkgs.nixlore.dev>
References: <247714@nixpkgs.nixlore.dev> <247714.rc1287450930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247714#discussion_r1287613663
X-GitHub-Login: booniepepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/dt/default.nix b/pkgs/tools/text/dt/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  nativeBuildInputs = [ zigHook ];
> +
> +  passthru.tests.version = testers.testVersion { package = finalAttrs.dt; };
> +
> +  meta = {
> +    homepage = "https://dt.plumbing";
> +    description = "Duct tape for your unix pipes";

Thanks for looking, I added it
