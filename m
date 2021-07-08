From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lighthouse: initial lighthouse ethereum service
Date: Thu, 08 Jul 2021 08:46:48 +0000
Message-ID: <128984.rc665995695@nixpkgs.nixlore.dev>
In-Reply-To: <128984.rc665792064@nixpkgs.nixlore.dev>
References: <128984@nixpkgs.nixlore.dev> <128984.rc665792064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128984#discussion_r665995695
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  pname = "lighthouse";
> +  version = "1.4.0";
> +
> +  src = fetchgit {
> +    url = "https://github.com/sigp/lighthouse.git";
> +    rev = "v${version}";
> +    sha256 = "05bp3qx79gkgrbl1mdz8khi16252xkzksll980f3bff2aka8sw04";
> +    # Version detection requires git to be present

I tried but it was painful to maintain and I had to rework it for every release. So I gave up and just let it do it's thing.
