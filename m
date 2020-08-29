From: "htr" <htr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffuf: init at 1.1.0
Date: Sat, 29 Aug 2020 20:52:28 +0000
Message-ID: <96636.rc479689103@nixpkgs.nixlore.dev>
In-Reply-To: <96636.rc479688928@nixpkgs.nixlore.dev>
References: <96636@nixpkgs.nixlore.dev> <96636.rc479688928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96636#discussion_r479689103
X-GitHub-Login: htr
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

oh, copy-paste fail. there are no tests, there are no failures.
