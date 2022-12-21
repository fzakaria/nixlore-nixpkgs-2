From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linux: simplify and document kernel customisation
Date: Wed, 21 Dec 2022 23:39:36 +0000
Message-ID: <207095.r1226895294@nixpkgs.nixlore.dev>
In-Reply-To: <207095@nixpkgs.nixlore.dev>
References: <207095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207095#pullrequestreview-1226895294
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll only comment on the nixos test related stuff.

The change is ok with me. I've kept it when converting from argument to option, but it seems like we don't need it, not in nixpkgs at least. Let's add a proper error message for it though, for outside use. See comment.
