From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyp: init at 1.1.0
Date: Sat, 22 Jul 2023 22:54:43 +0000
Message-ID: <244924.rc1271356528@nixpkgs.nixlore.dev>
In-Reply-To: <244924.patch.580102072a46@nixpkgs.nixlore.dev>
References: <244924@nixpkgs.nixlore.dev> <244924.patch.580102072a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244924#discussion_r1271356528
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/pyp/default.nix b/pkgs/tools/text/pyp/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    PATH=$out/bin:$PATH pytest
> +
> +    runHook postCheck
> +  '';

is `pytestCheckHook` not sufficient here?
