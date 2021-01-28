From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mark: init at version 3.5
Date: Thu, 28 Jan 2021 15:13:13 +0000
Message-ID: <110996.rc566170854@nixpkgs.nixlore.dev>
In-Reply-To: <110996.patch.a486c97544a5@nixpkgs.nixlore.dev>
References: <110996@nixpkgs.nixlore.dev> <110996.patch.a486c97544a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110996#discussion_r566170854
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mark/default.nix b/pkgs/tools/text/mark/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +buildGoModule rec {
> +  pname = "mark";
> +  version = "3.5";
> +
> +  src = fetchFromGitHub {
> +    owner  = "kovetskiy";
> +    repo   = "mark";
> +    rev    = "${version}";

```suggestion
    rev    = version;
```
