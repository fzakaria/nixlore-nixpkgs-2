From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xxh: init at 0.8.8
Date: Thu, 25 Nov 2021 16:57:23 +0000
Message-ID: <147189.rc757042801@nixpkgs.nixlore.dev>
In-Reply-To: <147189.rc756463695@nixpkgs.nixlore.dev>
References: <147189@nixpkgs.nixlore.dev> <147189.rc756463695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147189#discussion_r757042801
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xxh/default.nix b/pkgs/tools/networking/xxh/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  version = "0.8.7";
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-AKfiFBaV8DC/Z7Bc+ZpwcJor/mzYomUaQKKobKXICn4=";
> +  };
> +  propagatedBuildInputs = [ pexpect pyyaml openssh ];

I dunno, its test suite requires docker compose (https://github.com/xxh/xxh/blob/master/xde/docker-compose.yml).
