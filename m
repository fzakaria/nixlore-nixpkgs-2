From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envoy: init at 1.16.2
Date: Sat, 09 Jan 2021 05:46:19 +0000
Message-ID: <108741.rc554295845@nixpkgs.nixlore.dev>
In-Reply-To: <108741.patch.6e684ca91e89@nixpkgs.nixlore.dev>
References: <108741@nixpkgs.nixlore.dev> <108741.patch.6e684ca91e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108741#discussion_r554295845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/envoy/default.nix b/pkgs/servers/http/envoy/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    version = "1.16.2";
> +    commit = "e98e41a8e168af7acae8079fc0cd68155f699aa3";
> +  };
> +in
> +buildBazelPackage rec {
> +  pname = "envoy";
> +  version = srcVer.version;
> +  src = fetchFromGitHub {

```suggestion
  version = srcVer.version;

  src = fetchFromGitHub {
```
