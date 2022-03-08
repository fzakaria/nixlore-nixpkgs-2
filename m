From: "Gcenx" <Gcenx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk: init at 1.10
Date: Tue, 08 Mar 2022 16:41:41 +0000
Message-ID: <161522.rc821855511@nixpkgs.nixlore.dev>
In-Reply-To: <161522.rc821671693@nixpkgs.nixlore.dev>
References: <161522@nixpkgs.nixlore.dev> <161522.rc821671693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161522#discussion_r821855511
X-GitHub-Login: Gcenx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dxvk/darwin-moltenvk-compat.patch b/pkgs/misc/dxvk/darwin-moltenvk-compat.patch
> @@ -0,0 +1,59 @@
> +Source: https://github.com/Gcenx/MoltenVK/commit/1f268bd45f6c928784d7cb90dedce382895f10ae

> > > Also, as far as the async-dxvk patches go, I’m not really sure how to handle those. From what I understand, they don’t always work for everyone and may not work for every game.
> > 
> > 
> > Async can also get users banned
> 
> Is that because it trips anti-cheat detection in some online games? I found some old reddit posts re: _Overwatch_. Is there a better alternative to avoiding the hitching?

Anti cheat along with some other things.

The more correct way to avoid stuttering due to shader compilation is providing a prebuilt shader cache (what Proton and CX ports do)
