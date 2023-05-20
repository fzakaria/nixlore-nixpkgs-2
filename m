From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.denops-vim: init at 2023-01-20
Date: Sat, 20 May 2023 20:07:36 +0000
Message-ID: <212044.c1555986313@nixpkgs.nixlore.dev>
In-Reply-To: <212044@nixpkgs.nixlore.dev>
References: <212044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212044#issuecomment-1555986313
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@figsoda after light testing, I can't find any cases where it attempts to write to the Nix store.

I've applied your suggestion and patched denops.vim#L21.
