From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-configurable: rename from vim_configurable
Date: Sat, 13 Nov 2021 16:28:23 +0000
Message-ID: <145351.c968095190@nixpkgs.nixlore.dev>
In-Reply-To: <145351@nixpkgs.nixlore.dev>
References: <145351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145351#issuecomment-968095190
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like useless churn to me, especially as it's a nixpkgs specific function. If we have to change it, maybe we can can change it to `vimWrapper` to align it with neovim wrapper ? maybe it's not a wrapper though if it changes vim compilation options though.
