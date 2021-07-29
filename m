From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffsitter: init at 0.7.1
Date: Thu, 29 Jul 2021 10:56:43 +0000
Message-ID: <130835.rc679046453@nixpkgs.nixlore.dev>
In-Reply-To: <130835.rc673877969@nixpkgs.nixlore.dev>
References: <130835@nixpkgs.nixlore.dev> <130835.rc673877969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130835#discussion_r679046453
X-GitHub-Login: kevincox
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

If that is the case I am fine merging with it vendored. However it would nice to leave a comment explaining that it fetches its own treesitter and doesn't support an out-of-tree version. Ideally including a link to an upstream issue.
