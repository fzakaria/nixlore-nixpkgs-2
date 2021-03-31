From: "DiegoLelis" <DiegoLelis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kuttl: init at version 0.9.0
Date: Wed, 31 Mar 2021 20:12:36 +0000
Message-ID: <118113.rc605189509@nixpkgs.nixlore.dev>
In-Reply-To: <118113.rc605159994@nixpkgs.nixlore.dev>
References: <118113@nixpkgs.nixlore.dev> <118113.rc605159994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118113#discussion_r605189509
X-GitHub-Login: DiegoLelis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kuttl/default.nix b/pkgs/applications/networking/cluster/kuttl/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256:1shra42ifa2knxp58fj5hn074jg89f3nqdqk4rqbp3ybir84ahsd";
> +  
> +  subPackages = [ "cmd/kubectl-kuttl" ]; 
> +  
> +  buildFlagsArray = ''
> +    -ldflags=-s -w

Fixed
