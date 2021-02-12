From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bitlbee-facebook: Add agent version bump patch
Date: Fri, 12 Feb 2021 16:12:22 +0000
Message-ID: <112760.rc575335013@nixpkgs.nixlore.dev>
In-Reply-To: <112760.patch.049747374276@nixpkgs.nixlore.dev>
References: <112760@nixpkgs.nixlore.dev> <112760.patch.049747374276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112760#discussion_r575335013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix b/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix
> @@ -12,6 +12,17 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  # TODO: This patch should be included with the next release after v1.2.1
> +  #       these lines should be removed when this happens.
> +  patches = [
> +    (fetchpatch {
> +        name = "FB_ORCA_AGENT_version_bump.patch";
> +        url = "https://github.com/bitlbee/bitlbee-facebook/commit/49ea312d98b0578b9b2c1ff759e2cfa820a41f4d.patch";
> +        sha256 = "1c7ipbjg3560hg90zmg9r599287xfka1f7wxhiqzknikcjrcj8br";

```suggestion
        sha256 = "0nzyyg8pw4f2jcickcpxq7r2la5wgl7q6iz94lhzybrkhss5753d";
```
