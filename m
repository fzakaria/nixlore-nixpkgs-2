From: "haskie-lambda" <haskie-lambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Thu, 10 Jun 2021 13:31:03 +0000
Message-ID: <125350.rc649185308@nixpkgs.nixlore.dev>
In-Reply-To: <125350.rc649153725@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.rc649153725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r649185308
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +    rm typedb_java.patch
> +    rm typedb_wrapper.patch
> +  '';
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    mkdir "$out/server_data"
> +    mkdir "$out/server_log"

moved all `installCheckPhase` tests to the `passthru` test-suite
