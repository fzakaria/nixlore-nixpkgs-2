From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fold -> foldr
Date: Mon, 25 Jan 2021 17:59:28 +0000
Message-ID: <110742.rc563929679@nixpkgs.nixlore.dev>
In-Reply-To: <110742@nixpkgs.nixlore.dev>
References: <110742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110742#discussion_r563929679
X-GitHub-Login: SuperSandro2000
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

Is this supposed to just change the position of foldr?
