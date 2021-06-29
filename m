From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 0.0.15 -> 0.0.15
Date: Tue, 29 Jun 2021 15:15:27 +0000
Message-ID: <128594.c870688808@nixpkgs.nixlore.dev>
In-Reply-To: <128594@nixpkgs.nixlore.dev>
References: <128594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128594#issuecomment-870688808
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm working on a fix of the update script.
> 
> @mohe2015 I think this might be a bug with nixpkgs-update, since I'm pretty sure the interface of `passthru.updateScript` is not supposed to include committing anything.

It's not. See my [PR](https://github.com/NixOS/nixpkgs/pull/128633) and the old update script and you will see that it updated all editions of discord even if only the stable update was requested. So it couldn't work.
