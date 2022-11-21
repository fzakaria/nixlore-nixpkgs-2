From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marksman: init at 2022-12-28
Date: Mon, 21 Nov 2022 19:52:00 +0000
Message-ID: <193682.rc1028460369@nixpkgs.nixlore.dev>
In-Reply-To: <193682.patch.b918af263b69@nixpkgs.nixlore.dev>
References: <193682@nixpkgs.nixlore.dev> <193682.patch.b918af263b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193682#discussion_r1028460369
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/marksman/default.nix b/pkgs/development/tools/marksman/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +, marksman
> +, testVersion
> +}:
> +
> +buildDotnetModule rec {
> +  pname = "marksman";
> +  releaseTag = "2022-10-30";
> +  version = "unstable-${releaseTag}";

```suggestion
  version = "2022-10-30";
```
there was a confusion here. I thought this was an unstable tag.
