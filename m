From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oed: init at 6.7
Date: Tue, 22 Jun 2021 00:05:21 +0000
Message-ID: <127690.rc655784472@nixpkgs.nixlore.dev>
In-Reply-To: <127690.patch.8723ad90ebda@nixpkgs.nixlore.dev>
References: <127690@nixpkgs.nixlore.dev> <127690.patch.8723ad90ebda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127690#discussion_r655784472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/oed/default.nix b/pkgs/applications/editors/oed/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "oed";
> +  version = "6.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "ibara";
> +    repo = "${pname}";
> +    rev = "${pname}-${version}";

```suggestion
    repo = "oed";
    rev = "oed-${version}";
```
