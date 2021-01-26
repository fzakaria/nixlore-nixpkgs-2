From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fold -> foldr
Date: Tue, 26 Jan 2021 01:08:10 +0000
Message-ID: <110742.rc564146116@nixpkgs.nixlore.dev>
In-Reply-To: <110742.rc563929679@nixpkgs.nixlore.dev>
References: <110742@nixpkgs.nixlore.dev> <110742.rc563929679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110742#discussion_r564146116
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -79,7 +79,7 @@ let
>        recursiveUpdate matchAttrs overrideExisting getOutput getBin
>        getLib getDev getMan chooseDevOutputs zipWithNames zip
>        recurseIntoAttrs dontRecurseIntoAttrs;
> -    inherit (self.lists) singleton forEach foldr fold foldl foldl' imap0 imap1
> +    inherit (self.lists) singleton forEach fold foldr foldl foldl' imap0 imap1

Ah, good catch, I'll revert this.
