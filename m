From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-format: fix build
Date: Tue, 23 Mar 2021 13:39:52 +0000
Message-ID: <117342.c804911060@nixpkgs.nixlore.dev>
In-Reply-To: <117342@nixpkgs.nixlore.dev>
References: <117342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117342#issuecomment-804911060
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tad-lispy you can for instance define custom overlay in meantime. See https://nixos.wiki/wiki/Overlays. Anyway overlaying elm packages is a bit tedious because we don't export our package set. I think the most pragmatic approach for you would be to just rollback to version that was working. It's not like you loose much by having a week older channel.
