From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadered: init at 1.4.1
Date: Fri, 22 Jan 2021 07:29:21 +0000
Message-ID: <100140.rc562436018@nixpkgs.nixlore.dev>
In-Reply-To: <100140.rc531286338@nixpkgs.nixlore.dev>
References: <100140@nixpkgs.nixlore.dev> <100140.rc531286338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100140#discussion_r562436018
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/shadered/default.nix b/pkgs/development/tools/shadered/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "SHADERed";
> +  version = "1.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "dfranx";
> +    repo = "${pname}";
> +    rev = "v${version}";
> +    fetchSubmodules = true;

I would agree, but shadered depends on really specific versions of those libraries, so to keep it working it would prefer to keep it this way
