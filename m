From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cbqn: init at unstable-2021-08-24
Date: Sun, 26 Sep 2021 15:22:10 +0000
Message-ID: <135665.rc716219861@nixpkgs.nixlore.dev>
In-Reply-To: <135665.rc716193530@nixpkgs.nixlore.dev>
References: <135665@nixpkgs.nixlore.dev> <135665.rc716193530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135665#discussion_r716219861
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cbqn/default.nix b/pkgs/development/interpreters/cbqn/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +      doCheck = true;
> +      checkPhase = ''
> +        # Implement a very rudimentary smoke test
> +        echo "'w'+↕4" | ./BQN | grep "wxyz"
> +
> +        ./BQN ${libBQN}/test/this.bqn \
> +          | rg --passthru ${

Hmm yeah good point
