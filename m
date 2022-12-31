From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanjuuni: init at 0.2
Date: Sat, 31 Dec 2022 13:55:05 +0000
Message-ID: <208462.rc1059647593@nixpkgs.nixlore.dev>
In-Reply-To: <208462.patch.10b497b1ea1d@nixpkgs.nixlore.dev>
References: <208462@nixpkgs.nixlore.dev> <208462.patch.10b497b1ea1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208462#discussion_r1059647593
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/sanjuuni/default.nix b/pkgs/tools/graphics/sanjuuni/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "MCJack123";
> +    repo = "sanjuuni";
> +    rev = "0.2";
> +    sha256 = "sha256-WWDbPwiU4YD8XCMuqLWEGinpHkq2FNJZsz3GyVqjDHQ=";
> +  };
> +
> +  buildInputs = [
> +    pkg-config

`pkg-config` goes into `nativeBuildInputs`.
