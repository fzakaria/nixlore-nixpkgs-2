From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffsitter: init at 0.7.1
Date: Thu, 26 Aug 2021 17:44:32 +0000
Message-ID: <130835.rc696848764@nixpkgs.nixlore.dev>
In-Reply-To: <130835.rc673877969@nixpkgs.nixlore.dev>
References: <130835@nixpkgs.nixlore.dev> <130835.rc673877969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130835#discussion_r696848764
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/diffsitter/default.nix b/pkgs/tools/text/diffsitter/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "0.6.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "afnanenayet";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-I4DruNglY8iok+UN/nvlKoqQJgL+F9O+9S0+64lk7OE=";
> +    fetchSubmodules = true;

> Please use the tree sitter from nixpkgs.

It should be possible after this is done upstream:

https://github.com/afnanenayet/diffsitter/issues/167
https://github.com/afnanenayet/diffsitter/pull/177
