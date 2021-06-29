From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 0.0.15 -> 0.0.15
Date: Tue, 29 Jun 2021 15:10:11 +0000
Message-ID: <128594.c870684542@nixpkgs.nixlore.dev>
In-Reply-To: <128594@nixpkgs.nixlore.dev>
References: <128594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128594#issuecomment-870684542
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm working on a fix of the update script.

@mohe2015 I think this might be a bug with nixpkgs-update, since I'm pretty sure the interface of `passthru.updateScript` is not supposed to include committing anything.
