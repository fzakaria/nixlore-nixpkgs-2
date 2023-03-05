From: "duxovni" <duxovni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decker: init at 1.31
Date: Sun, 05 Mar 2023 08:23:21 +0000
Message-ID: <206472.rc1125619846@nixpkgs.nixlore.dev>
In-Reply-To: <206472.r1325171054@nixpkgs.nixlore.dev>
References: <206472@nixpkgs.nixlore.dev> <206472.r1325171054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206472#discussion_r1125619846
X-GitHub-Login: duxovni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/decker/default.nix b/pkgs/applications/misc/decker/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  pname = "decker";
> +  version = "1.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "JohnEarnest";
> +    repo = "Decker";
> +    rev = "v${version}";
> +    sha256 = "sha256-oT/at3hcLq+W80ogPfCU/f1OCSnboAt4xl7QNDpwu6Y=";

```suggestion
  version = "1.12";

  src = fetchFromGitHub {
    owner = "JohnEarnest";
    repo = "Decker";
    rev = "v${version}";
    sha256 = "0f1an90d326hpdch657lncwpms54bp24zcmnjdfsybiij9q9v6rm";
```
