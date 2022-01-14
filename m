From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Fri, 14 Jan 2022 00:39:38 +0000
Message-ID: <147658.rc784428132@nixpkgs.nixlore.dev>
In-Reply-To: <147658.patch.e326a9bd9e06@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev> <147658.patch.e326a9bd9e06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658#discussion_r784428132
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -6,7 +6,7 @@
>  , glibcLocales ? null, procps ? null
>  
>  # now defaults to false because some tests can be flaky (clipboard etc)
> -, doCheck ? false
> +, doCheck ? false, link-lstdcpp ? false

```suggestion
, doCheck ? false
```
