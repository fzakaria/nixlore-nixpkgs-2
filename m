From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minigalaxy: adds support for windows games
Date: Tue, 18 Jan 2022 19:08:32 +0000
Message-ID: <154238.c1015736119@nixpkgs.nixlore.dev>
In-Reply-To: <154238@nixpkgs.nixlore.dev>
References: <154238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154238#issuecomment-1015736119
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have much experience with this, but I think the wrapper + module commits are a lot overhead for little benefit.

Wouldn't it be better to use something like in fossil package https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/fossil/default.nix#L14 with a conditional, and just add the wine to the bin path depending on the condition?
