From: "V0ldek" <V0ldek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsonpath: init at 0.3.2
Date: Tue, 28 Mar 2023 10:41:28 +0000
Message-ID: <223333.rc1150388134@nixpkgs.nixlore.dev>
In-Reply-To: <223333.patch.2799851afb30@nixpkgs.nixlore.dev>
References: <223333@nixpkgs.nixlore.dev> <223333.patch.2799851afb30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223333#discussion_r1150388134
X-GitHub-Login: V0ldek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/rsonpath/default.nix b/pkgs/development/tools/misc/rsonpath/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Blazing fast Rust JSONPath query engine";
> +    homepage = "https://github.com/v0ldek/rsonpath";
> +    changelog = "https://github.com/v0ldek/rsonpath/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ figsoda ];
> +    # build fails on platforms without simd support, even when withSimd = false

Hey @figsoda, I'm the dev of the `rsonpath` package. Would you be able to share a repro of this issue, so I can dig into it and resolve? The build log itself might be enough for me to track down the issue.
