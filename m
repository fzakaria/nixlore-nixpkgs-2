From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixVersions.nix_2_10: init at 2.10.0
Date: Wed, 13 Jul 2022 17:54:24 +0000
Message-ID: <181180.c1183515215@nixpkgs.nixlore.dev>
In-Reply-To: <181180@nixpkgs.nixlore.dev>
References: <181180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181180#issuecomment-1183515215
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao I think we have two options here:
1. Wait a few days to see if a new release comes out fixing those bugs, then merge this as-is.
2. Add `nix_2_10`, but don't make it the default, also removing the change to fallback paths. Make it the default and update fallback paths in the future, once the issues are ironed out.

Since you're doing the work, I'd like to know what you prefer. Is there another avenue I'm missing?
