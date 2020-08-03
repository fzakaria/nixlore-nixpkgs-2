From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakoune: rework plugin support
Date: Mon, 03 Aug 2020 19:17:47 +0000
Message-ID: <91792.r460279103@nixpkgs.nixlore.dev>
In-Reply-To: <91792@nixpkgs.nixlore.dev>
References: <91792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91792#pullrequestreview-460279103
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think I (the original author of the plugin support being changed here) like this approach.

:+1: Using symlinkJoin.
:+1: Copying the kak binary instead of the big and potentially fragile wrapper script.
👎 Renaming the packages.

Renaming the packages will break existing users.  `kakoune-unwrapped` was the name introduced by the original PR, based on a request from @teto and precedent with neovim.  I'm happy to go along with a name change *if* Nix has decided on a de-facto naming convention for this pattern, but otherwise it seems arbitrary.
