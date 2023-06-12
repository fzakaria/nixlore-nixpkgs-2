From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mermaid-filter: init at 1.4.6
Date: Mon, 12 Jun 2023 13:41:32 +0000
Message-ID: <236667.rc1226687239@nixpkgs.nixlore.dev>
In-Reply-To: <236667.patch.0de6d03421dc@nixpkgs.nixlore.dev>
References: <236667@nixpkgs.nixlore.dev> <236667.patch.0de6d03421dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236667#discussion_r1226687239
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mermaid-filter/default.nix b/pkgs/tools/misc/mermaid-filter/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +buildNpmPackage rec {
> +  pname = "mermaid-filter";
> +  version = "1.4.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "raghur";
> +    repo = pname;

```suggestion
    repo = "mermaid-filter";
```
Although `repo = pname` is a common expression, it is semantically different and should be avoided.
