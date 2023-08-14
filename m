From: "magnouvean" <magnouvean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g4music: init at 2.4
Date: Mon, 14 Aug 2023 17:58:55 +0000
Message-ID: <242943.rc1293797394@nixpkgs.nixlore.dev>
In-Reply-To: <242943.rc1293008678@nixpkgs.nixlore.dev>
References: <242943@nixpkgs.nixlore.dev> <242943.rc1293008678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242943#discussion_r1293797394
X-GitHub-Login: magnouvean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/g4music/default.nix b/pkgs/applications/audio/g4music/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    owner = "neithern";
> +    repo = "g4music";
> +    rev = "v${version}";
> +    sha256 = "sha256-y3G34NQEKPc145jLr98I6GaflzzgMVCCFLdcJDVkn8I=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake

This appears to have been needed in the previous version (2.4), but I have now moved the version to 3.2 (see latest commit) and thus I have also removed this now
