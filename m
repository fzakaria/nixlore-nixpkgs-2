From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starlark: init at unstable-2022-03-02
Date: Tue, 05 Apr 2022 12:11:58 +0000
Message-ID: <160850.rc842711010@nixpkgs.nixlore.dev>
In-Reply-To: <160850.rc820162814@nixpkgs.nixlore.dev>
References: <160850@nixpkgs.nixlore.dev> <160850.rc820162814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160850#discussion_r842711010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/starlark/default.nix b/pkgs/development/interpreters/starlark/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/google/starlark-go";
> +    description = "Starlark in Go: the Starlark configuration language, implemented in Go";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ aaronjheng ];

No, it is ``platforms.linux ++ platforms.darwin`` because go does not work currently on any other platform.
