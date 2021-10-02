From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbqn: init at unstable-2021-09-03
Date: Sat, 02 Oct 2021 13:00:55 +0000
Message-ID: <139572.rc720676872@nixpkgs.nixlore.dev>
In-Reply-To: <139572.rc716264858@nixpkgs.nixlore.dev>
References: <139572@nixpkgs.nixlore.dev> <139572.rc716264858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139572#discussion_r720676872
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dbqn/default.nix b/pkgs/development/interpreters/dbqn/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +    # Only prints results, so we need to check success
> +    "$out/bin/dbqn" ./test/test | tee /dev/stderr | grep -v "Passed all" && exit 1
> +
> +    runHook postInstallCheck
> +  '';
> +
> +  meta = {

Doesn't make a difference.
