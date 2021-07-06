From: "RealityAnomaly" <RealityAnomaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fort-validator: init at 1.5.0
Date: Tue, 06 Jul 2021 22:27:11 +0000
Message-ID: <129389.rc664916155@nixpkgs.nixlore.dev>
In-Reply-To: <129389.rc664682020@nixpkgs.nixlore.dev>
References: <129389@nixpkgs.nixlore.dev> <129389.rc664682020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129389#discussion_r664916155
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/fort-validator/default.nix b/pkgs/tools/networking/fort-validator/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "FORT-validator";
> +    rev = "v${version}";
> +    sha256 = "sha256-sldN/xg+agdunTln2q03XEjSwyDtDJucv+9YizP4nw8=";
> +  };
> +
> +  buildInputs = [
> +    jansson
> +    rsync

I've moved this to native.
