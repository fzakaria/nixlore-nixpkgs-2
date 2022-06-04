From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goresym: init at 1.2
Date: Sat, 04 Jun 2022 06:21:29 +0000
Message-ID: <175960.rc889493122@nixpkgs.nixlore.dev>
In-Reply-To: <175960.patch.62ed5fc1008d@nixpkgs.nixlore.dev>
References: <175960@nixpkgs.nixlore.dev> <175960.patch.62ed5fc1008d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175960#discussion_r889493122
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/goresym/default.nix b/pkgs/development/tools/goresym/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "sha256-XDy6qALE2xuOVQHuuvU/gOyTRZ/6CWpyjN3i7VmznoI=";
> +  };
> +
> +  subPackages = [ "." ];
> +
> +  vendorSha256 = "sha256-dnQ/tP4RS6WkACobfW7jTTJSHbLrdlZDy1fmO65743Q=";
> +
> +  doCheck = false;

Can you add a comment explaining why the tests must be disabled?
