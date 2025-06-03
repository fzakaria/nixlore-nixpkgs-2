From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkRenamedOptionModule doesn't work in submodules
Date: Tue, 03 Jun 2025 14:32:07 +0000
Message-ID: <96006.c2935599033@nixpkgs.nixlore.dev>
In-Reply-To: <96006@nixpkgs.nixlore.dev>
References: <96006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96006#issuecomment-2935599033
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/391544 intends to provide a mechanism to carry relevant info out of a `submodule` and/or `attrsOf` without polluting `config`, after which we can start to generalize `mkRenamedOptionModule` (replacing or complementing it, most likely).
