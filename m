From: "maaslalani" <maaslalani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: init at 1.2.1
Date: Wed, 22 Jun 2022 13:25:56 +0000
Message-ID: <176812.rc903741593@nixpkgs.nixlore.dev>
In-Reply-To: <176812.rc895690936@nixpkgs.nixlore.dev>
References: <176812@nixpkgs.nixlore.dev> <176812.rc895690936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176812#discussion_r903741593
X-GitHub-Login: maaslalani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/revive/default.nix b/pkgs/development/tools/revive/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mgechev";
> +    repo = "revive";
> +    rev = "v${version}";
> +    sha256 = "sha256-V0YWp4zQduW+cnuiVoEAPxDnsA4OR0TnJdoOF9TdRjw=";
> +  };
> +
> +  doCheck = false;

Sorry about that, is the current comment more descriptive / acceptable?
