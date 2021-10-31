From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ndn-tools: init at 0.7.1
Date: Sun, 31 Oct 2021 22:41:56 +0000
Message-ID: <144012.rc739886611@nixpkgs.nixlore.dev>
In-Reply-To: <144012.patch.0db450fc4f2b@nixpkgs.nixlore.dev>
References: <144012@nixpkgs.nixlore.dev> <144012.patch.0db450fc4f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144012#discussion_r739886611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ndn-tools/default.nix b/pkgs/tools/networking/ndn-tools/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "named-data";
> +    repo = pname;
> +    rev = "${pname}-${version}";
> +    sha256 = "1q2d0v8srqjbvigr570qw6ia0d9f88aj26ccyxkzjjwwqdx3y4fy";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config wafHook doxygen python3 python3Packages.sphinx ];

Do we even build the docs?
