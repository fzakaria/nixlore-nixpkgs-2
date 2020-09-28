From: "ento" <ento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Mon, 28 Sep 2020 10:21:01 +0000
Message-ID: <98734.rc495836406@nixpkgs.nixlore.dev>
In-Reply-To: <98734@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r495836406
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zerobin/default.nix b/pkgs/applications/misc/zerobin/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +buildPythonApplication rec {
> +  pname = "zerobin";
> +  version = "1.0.5";
> +  src = fetchFromGitHub {
> +    owner = "Tygs";
> +    repo = "0bin";
> +    rev = "v${version}";
> +    sha256 = "sha256-JvgPWkycHJApHZJcvf3Oxm0fq625jr0FJ5/6IRAc3rU";

Another SRI hash has snuck in

```
$ nix to-base32 "sha256-JvgPWkycHJApHZJcvf3Oxm0fq625jr0FJ5/6IRAc3rU"
1dfy3h823ylz4w2vv3mrmnmiyvf6rvyvsp4j3llr074w9id0zy16
```
