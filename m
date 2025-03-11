From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfel: init at 1.3.2
Date: Tue, 11 Mar 2025 18:53:34 +0000
Message-ID: <170976.rc1989947730@nixpkgs.nixlore.dev>
In-Reply-To: <170976.patch.a1f1c99444b5@nixpkgs.nixlore.dev>
References: <170976@nixpkgs.nixlore.dev> <170976.patch.a1f1c99444b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170976#discussion_r1989947730
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfel/package.nix b/pkgs/by-name/xf/xfel/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "xfel";
> +  version = "1.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "xboot";
> +    repo = pname;

```suggestion
    repo = "xfel";
```
#277994
