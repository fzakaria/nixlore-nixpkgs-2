From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krew: init at 0.4.0
Date: Tue, 08 Dec 2020 17:43:30 +0000
Message-ID: <104910.rc538650812@nixpkgs.nixlore.dev>
In-Reply-To: <104910.rc537885534@nixpkgs.nixlore.dev>
References: <104910@nixpkgs.nixlore.dev> <104910.rc537885534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104910#discussion_r538650812
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/krew/default.nix b/pkgs/development/tools/krew/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "krew";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "kubernetes-sigs";
> +    repo = "krew";
> +    sha256 = "1fcbpipnbms096c36b2z06ysfwyjj22lm1zd1r5xlv5gp24qimlv";

Updated
