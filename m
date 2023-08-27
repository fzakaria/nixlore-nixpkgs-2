From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccoctl: init at 4.13.0
Date: Sun, 27 Aug 2023 05:30:39 +0000
Message-ID: <251499.rc1306602294@nixpkgs.nixlore.dev>
In-Reply-To: <251499.rc1306374309@nixpkgs.nixlore.dev>
References: <251499@nixpkgs.nixlore.dev> <251499.rc1306374309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251499#discussion_r1306602294
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ccoctl/default.nix b/pkgs/applications/networking/cluster/ccoctl/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "openshift";
> +    repo = "cloud-credential-operator";
> +    rev = version;
> +    hash = "sha256-zWOIRfltCOvkYpk9flvS7pBtfeLhBGwAJNe6WfrEd9c=";
> +  };
> +
> +  vendorSha256 = null;

Maybe you could add a short comment about it?
