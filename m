From: "heph2" <heph2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goflow: init at 3.4.3
Date: Tue, 08 Mar 2022 16:56:20 +0000
Message-ID: <162746.rc821870570@nixpkgs.nixlore.dev>
In-Reply-To: <162746.rc820147752@nixpkgs.nixlore.dev>
References: <162746@nixpkgs.nixlore.dev> <162746.rc820147752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162746#discussion_r821870570
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/goflow/default.nix b/pkgs/tools/networking/goflow/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cloudflare";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-Upxeik2Db7XjPCooCjvBINiAw6Nq+i7oMo9nbG8ecDs=";
> +  };
> +
> +  doCheck = false;

I forgot to enable them :/
I just apply the suggestions. Thanks and sorry for the delay :D
