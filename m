From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsduck: init at 3.31-2761
Date: Sat, 10 Sep 2022 18:00:15 +0000
Message-ID: <190692.rc967684562@nixpkgs.nixlore.dev>
In-Reply-To: <190692.patch.25d00141a812@nixpkgs.nixlore.dev>
References: <190692@nixpkgs.nixlore.dev> <190692.patch.25d00141a812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190692#discussion_r967684562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/tsduck/default.nix b/pkgs/tools/video/tsduck/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "tsduck";
> +  version = "v3.31-2761";
> +
> +  src = fetchFromGitHub {
> +    owner = "tsduck";
> +    repo = pname;
> +    rev = version;

```suggestion
  pname = "tsduck";
  version = "3.31-2761";

  src = fetchFromGitHub {
    owner = "tsduck";
    repo = pname;
    rev = "v${version}";
```
