From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: use non-binary wrapper for wrapGAppsHook where appropriate
Date: Tue, 10 May 2022 11:41:54 +0000
Message-ID: <172320.c1122279166@nixpkgs.nixlore.dev>
In-Reply-To: <172320@nixpkgs.nixlore.dev>
References: <172320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172320#issuecomment-1122279166
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, but none of those I could find (`grep -e "--(add-flags|prefix|suffix|set|argv0).*\\\\('')?\\\$"`) are using `wrapGAppsHook`, so the fix is less urgent.

I think e.g. [cryptomator](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/cryptomator/default.nix) is also broken, unless I am mistaken?
