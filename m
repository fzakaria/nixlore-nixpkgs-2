From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flare-floss: 1.7.0 -> 2.0.0
Date: Fri, 29 Jul 2022 18:13:24 +0000
Message-ID: <182814.rc933511765@nixpkgs.nixlore.dev>
In-Reply-To: <182814.patch.ec0058d69ead@nixpkgs.nixlore.dev>
References: <182814@nixpkgs.nixlore.dev> <182814.patch.ec0058d69ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182814#discussion_r933511765
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/flare-floss/default.nix b/pkgs/tools/security/flare-floss/default.nix
> @@ -1,45 +1,110 @@
> [...]
> +
> +    src = fetchPypi {
> +      inherit pname version;
> +      sha256 = "sha256-EJzVhcrEEpf3EQPDxCrG73N58peI61TLdRvlpmO7I1o=";
> +    };
> +
> +    propagatedBuildInputs = [ decorator_4_4_2 setuptools ];
> +    checkInputs = [ nose pytest pytestCheckHook ];

```suggestion
    checkInputs = [ nose pytestCheckHook ];
```
