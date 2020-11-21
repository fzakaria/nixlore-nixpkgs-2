From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellhub-agent: Add service and package expressions
Date: Sat, 21 Nov 2020 00:23:52 +0000
Message-ID: <104419.rc528036594@nixpkgs.nixlore.dev>
In-Reply-To: <104419.rc528019902@nixpkgs.nixlore.dev>
References: <104419@nixpkgs.nixlore.dev> <104419.rc528019902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104419#discussion_r528036594
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/shellhub-agent/default.nix b/pkgs/applications/networking/shellhub-agent/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "shellhub-io";
> +    repo = "shellhub";
> +    sha256 = "0cd41ing1pcf1bdaaq00w5h7lih5j2kcaa0m41g3ikm3vd1w5qna";
> +  };
> +
> +  patches = [ ./go-mod-tidy.patch ];

We are working on the 0.5.0 release and I'll update it once it is released, dropping this patch.
