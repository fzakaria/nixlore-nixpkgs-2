From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nzbhydra2: init at 3.8.0
Date: Fri, 27 Nov 2020 01:34:25 +0000
Message-ID: <99559.rc531311695@nixpkgs.nixlore.dev>
In-Reply-To: <99559.patch.6876b8b8d7d4@nixpkgs.nixlore.dev>
References: <99559@nixpkgs.nixlore.dev> <99559.patch.6876b8b8d7d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99559#discussion_r531311695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nzbhydra2/default.nix b/pkgs/servers/nzbhydra2/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "nzbhydra2";
> +  version = "2.29.1";
> +
> +  src = fetchzip {
> +    url =
> +      "https://github.com/theotherp/${pname}/releases/download/v${version}/${pname}-${version}-linux.zip";

```suggestion
    url = "https://github.com/theotherp/${pname}/releases/download/v${version}/${pname}-${version}-linux.zip";
```
