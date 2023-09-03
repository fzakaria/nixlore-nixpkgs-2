From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emilua: init at 0.4.3
Date: Sun, 03 Sep 2023 11:36:25 +0000
Message-ID: <253005.rc1314239164@nixpkgs.nixlore.dev>
In-Reply-To: <253005.patch.060fc25461de@nixpkgs.nixlore.dev>
References: <253005@nixpkgs.nixlore.dev> <253005.patch.060fc25461de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253005#discussion_r1314239164
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +  src = fetchFromGitLab {
> +      owner = "emilua";
> +      repo = "emilua";
> +      rev = "v${version}";
> +      hash = "sha256-vZITPQ1qUHhw24c0HKdR6VenviOc6JizQQ8w7K94irc=";
> +  };
> +
> +  buildInputs = [

What was your reasoning to fill the `buildInputs` and  `nativeBuildInputs` lists? They look mixed and random.
