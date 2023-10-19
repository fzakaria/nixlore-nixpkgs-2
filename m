From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] scalingo: init at 1.29.1
Date: Thu, 19 Oct 2023 07:24:02 +0000
Message-ID: <224858.rc1365033940@nixpkgs.nixlore.dev>
In-Reply-To: <224858.patch.cc298ebf7dfc@nixpkgs.nixlore.dev>
References: <224858@nixpkgs.nixlore.dev> <224858.patch.cc298ebf7dfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224858#discussion_r1365033940
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scalingo/default.nix b/pkgs/development/tools/scalingo/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  vendorHash = null;
> +
> +  ldflags = [
> +    "-w"
> +    "-s"
> +  ];
> +
> +  preConfigure = ''

```suggestion
  preCheck = ''
```
