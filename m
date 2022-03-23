From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justify: init at unstable-2022-03-19
Date: Wed, 23 Mar 2022 04:01:56 +0000
Message-ID: <165195.rc832827508@nixpkgs.nixlore.dev>
In-Reply-To: <165195.patch.9980495d9c92@nixpkgs.nixlore.dev>
References: <165195@nixpkgs.nixlore.dev> <165195.patch.9980495d9c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165195#discussion_r832827508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/justify/default.nix b/pkgs/tools/text/justify/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://tildegit.org/jns/justify.git";
> +    rev = "0d397c20ed921c8e091bf18e548d174e15810e62";
> +    sha256 = "sha256-406OhJt2Ila/LIhfqJXhbFqFxJJiRyMVI4/VK8Y43kc=";
> +  };
> +
> +  buildInputs = [ cmake ];

```suggestion
  nativeBuildInputs = [ cmake ];
```
