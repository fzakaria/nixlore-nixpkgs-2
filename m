From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packcc: init at 1.8.0
Date: Sun, 11 Sep 2022 17:59:01 +0000
Message-ID: <190770.rc967865460@nixpkgs.nixlore.dev>
In-Reply-To: <190770.patch.5d3b91f9a039@nixpkgs.nixlore.dev>
References: <190770@nixpkgs.nixlore.dev> <190770.patch.5d3b91f9a039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190770#discussion_r967865460
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/packcc/default.nix b/pkgs/development/tools/packcc/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "packcc";
> +  version = "1.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "arithy";
> +    repo = pname;

I think this is a bit more readable.

```suggestion
    repo = "packcc";
```
