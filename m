From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] soundux: init at 0.2.7
Date: Mon, 15 Aug 2022 23:32:07 +0000
Message-ID: <185858.rc946220260@nixpkgs.nixlore.dev>
In-Reply-To: <185858.rc943817070@nixpkgs.nixlore.dev>
References: <185858@nixpkgs.nixlore.dev> <185858.rc943817070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185858#discussion_r946220260
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundux/default.nix b/pkgs/applications/audio/soundux/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    makeBinaryWrapper
> +    autoPatchelfHook

You're right, I should not be using `autoPatchelfHook`.  I had misunderstood its purpose.
