From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadered: init at 1.4.1
Date: Fri, 27 Nov 2020 01:05:18 +0000
Message-ID: <100140.rc531286338@nixpkgs.nixlore.dev>
In-Reply-To: <100140.patch.acae9b0336b7@nixpkgs.nixlore.dev>
References: <100140@nixpkgs.nixlore.dev> <100140.patch.acae9b0336b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100140#discussion_r531286338
X-GitHub-Login: SuperSandro2000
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

I think we should use the system libraries instead the vendored ones.
