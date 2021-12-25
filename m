From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xxh: init at 0.8.8
Date: Sat, 25 Dec 2021 12:14:47 +0000
Message-ID: <147189.rc775135737@nixpkgs.nixlore.dev>
In-Reply-To: <147189.rc756463695@nixpkgs.nixlore.dev>
References: <147189@nixpkgs.nixlore.dev> <147189.rc756463695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147189#discussion_r775135737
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

Similar issue arise with xde.
At the end of the day the project itself is already running CI tests and it's python, so I'm not too worried
