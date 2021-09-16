From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffsitter: init at 0.7.1
Date: Thu, 16 Sep 2021 14:38:36 +0000
Message-ID: <130835.rc710184034@nixpkgs.nixlore.dev>
In-Reply-To: <130835.rc673877969@nixpkgs.nixlore.dev>
References: <130835@nixpkgs.nixlore.dev> <130835.rc673877969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130835#discussion_r710184034
X-GitHub-Login: figsoda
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

for now maybe we can use an approach similar to #138151
