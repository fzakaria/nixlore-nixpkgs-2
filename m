From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] os-specific/linux: replace name with pname&version
Date: Sun, 29 Aug 2021 02:49:23 +0000
Message-ID: <135921.rc697946079@nixpkgs.nixlore.dev>
In-Reply-To: <135921.patch.540499bf10a4@nixpkgs.nixlore.dev>
References: <135921@nixpkgs.nixlore.dev> <135921.patch.540499bf10a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135921#discussion_r697946079
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/afuse/default.nix b/pkgs/os-specific/linux/afuse/default.nix
> @@ -1,11 +1,14 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/pcarrier/afuse/archive/v0.4.1.tar.gz";
> -    sha256 = "1sfhicmxppkvdd4z9klfn63snb71gr9hff6xij1gzk94xg6m0ycc";
> +  src = fetchFromGitHub {
> +    owner = "pcarrier";
> +     repo = "afuse";
> +    rev = "v${version}";
> +    sha256 = "06i855h8a1w2jfly2gfy7vwhb2fp74yxbf3r69s28lki2kzwjar6";

Nit: indent.

```suggestion
    owner = "pcarrier";
    repo = "afuse";
    rev = "v${version}";
    sha256 = "06i855h8a1w2jfly2gfy7vwhb2fp74yxbf3r69s28lki2kzwjar6";
```
