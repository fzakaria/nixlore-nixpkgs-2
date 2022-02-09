From: "Gcenx" <Gcenx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Wed, 09 Feb 2022 22:19:57 +0000
Message-ID: <158534.c1034251945@nixpkgs.nixlore.dev>
In-Reply-To: <158534@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#issuecomment-1034251945
X-GitHub-Login: Gcenx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can see an argument that the DXVK patch should be moved to the WINE derivation, which would then use `overrideAttrs` to apply the patch. I think that risks getting messy (e.g., if the patch gets out of sync), but I’m not set against it if that would be a better approach. Otherwise, you’re right. I don’t want to break apps by advertising extensions that aren’t actually implemented (hence the default to being off).

I’d forgo the patch in this keeping it inline with upstream and building MoltenVK with the DXVK patch from within the later wine package.
