From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.terraformpy
Date: Fri, 10 Dec 2021 02:09:33 +0000
Message-ID: <148084.rc766290192@nixpkgs.nixlore.dev>
In-Reply-To: <148084.patch.25d6ed18233e@nixpkgs.nixlore.dev>
References: <148084@nixpkgs.nixlore.dev> <148084.patch.25d6ed18233e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148084#discussion_r766290192
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/schematics/default.nix b/pkgs/development/python-modules/schematics/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-jclKcX/4QbRCuWKdKq97Wo3q10Rbkt7/R8AJQTwnwVk=";
> +  };
> +
> +  buildInputs = [

```suggestion
  nativeBuildInputs = [
```
