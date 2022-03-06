From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unigine-heaven: init at 4.0
Date: Sun, 06 Mar 2022 19:24:35 +0000
Message-ID: <161221.rc820276087@nixpkgs.nixlore.dev>
In-Reply-To: <161221@nixpkgs.nixlore.dev>
References: <161221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161221#discussion_r820276087
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine_heaven/default.nix b/pkgs/applications/graphics/unigine_heaven/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    "x86"
> +  else
> +    throw "Unsupported platform ${stdenv.hostPlatform.system}";
> +
> +in
> +
> +stdenv.mkDerivation {
> +  pname = "Unigine_Heaven";

```suggestion
  pname = "unigine-heaven";
```

To match the existing valley benchmark package.
