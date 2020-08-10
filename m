From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doppler: init at 3.9.1
Date: Mon, 10 Aug 2020 01:15:03 +0000
Message-ID: <94828.rc467653738@nixpkgs.nixlore.dev>
In-Reply-To: <94828.rc467619677@nixpkgs.nixlore.dev>
References: <94828@nixpkgs.nixlore.dev> <94828.rc467619677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94828#discussion_r467653738
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/doppler/default.nix b/pkgs/tools/security/doppler/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    inherit sha256;
> +
> +    owner = "dopplerhq";
> +    repo = "cli";
> +    rev = version;
> +  };

I'm just one person, and I agree that it's largely preference. The only "hard" fact is that it's "more expensive" to evaluate a `rec` attrset vs a non-rec attrset. However, I'm not sure what the performance is with the let bindings vs a rec attrset

@domenkozar not sure if you have something you would like to contribute to this discusison
