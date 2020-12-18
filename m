From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffuf: init at 1.1.0
Date: Fri, 18 Dec 2020 09:16:40 +0000
Message-ID: <96636.rc545695239@nixpkgs.nixlore.dev>
In-Reply-To: <96636.rc479688928@nixpkgs.nixlore.dev>
References: <96636@nixpkgs.nixlore.dev> <96636.rc479688928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96636#discussion_r545695239
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ffuf/default.nix b/pkgs/tools/security/ffuf/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "ffuf";
> +    rev = "v${version}";
> +    sha256 = "1jb2x0ybcb9zkqm7flpmr0hd3171xvnn6kxmfcgds4x8l9fbmxnr";
> +  };
> +
> +  vendorSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
> +
> +  doCheck = false;

@htr you don't have to comment exactly why the tests fail - you can write something simple as `# tests fail`.
