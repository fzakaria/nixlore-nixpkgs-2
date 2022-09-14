From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.consul2: init at 0.1.5
Date: Wed, 14 Sep 2022 11:54:54 +0000
Message-ID: <191068.rc970708451@nixpkgs.nixlore.dev>
In-Reply-To: <191068.rc970133394@nixpkgs.nixlore.dev>
References: <191068@nixpkgs.nixlore.dev> <191068.rc970133394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191068#discussion_r970708451
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/consul2/default.nix b/pkgs/development/python-modules/consul2/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "0.1.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-KchZ3nPhfzarmb6DH9wdkk8W6HciMyd6KO+St7mZlc0=";
> +  };
> +
> +  buildInputs = [ requests six pytest ];

Good point about `buildInputs`. As for tests, you're right, I should be using `checkInputs` for that. And I will see if I can actually make the tests work.
