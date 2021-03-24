From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compsize: use upstream's installer
Date: Wed, 24 Mar 2021 17:53:26 +0000
Message-ID: <117438.c806035755@nixpkgs.nixlore.dev>
In-Reply-To: <117438@nixpkgs.nixlore.dev>
References: <117438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117438#issuecomment-806035755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Exactly. That's why it might be better to remove for now. Having bits and pieces of formatting is just noise in the commit at this point. If nixpkgs-fmt was currently being used tree wide, I would say it's more acceptable since it should have been conforming and wasn't. Even at that time, I'd probably still recommend it be put in a separate commit.

The formatting change is very minor and it is totally fine to include this in another commit and we very often do this to keep the commit count reasonable. It will most likely never create a merge conflict and if we cleanly separate every change the commit count would just explode.
