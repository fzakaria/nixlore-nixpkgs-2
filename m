From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tusd: init at 1.8.0
Date: Mon, 05 May 2025 00:14:39 +0000
Message-ID: <167076.rc2072752447@nixpkgs.nixlore.dev>
In-Reply-To: <167076.rc2072567601@nixpkgs.nixlore.dev>
References: <167076@nixpkgs.nixlore.dev> <167076.rc2072567601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167076#discussion_r2072752447
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tusd/package.nix b/pkgs/by-name/tu/tusd/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    export TUSD_BINARY=$PWD/../go/bin/tusd
> +  '';
> +
> +  passthru.tests.tusd = nixosTests.tusd;
> +
> +  meta = with lib; {
> +    description = "Reference server implementation in Go of tus: the open protocol for resumable file uploads";
> +    license = licenses.mit;

Done.
