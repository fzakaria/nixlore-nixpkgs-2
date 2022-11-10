From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lls: init at 0.1.0
Date: Thu, 10 Nov 2022 17:09:58 +0000
Message-ID: <200214.rc1019407250@nixpkgs.nixlore.dev>
In-Reply-To: <200214.patch.b5a6fbbcffc1@nixpkgs.nixlore.dev>
References: <200214@nixpkgs.nixlore.dev> <200214.patch.b5a6fbbcffc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200214#discussion_r1019407250
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/lls/default.nix b/pkgs/applications/networking/lls/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "lls";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jcaesar";
> +    repo = "lls";
> +    rev = "v0.1.0";

```suggestion
    rev = "v${version}";
```
