From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: exclude from auto-updates, documenting decision
Date: Tue, 06 Jul 2021 12:04:08 +0000
Message-ID: <129431.c874701247@nixpkgs.nixlore.dev>
In-Reply-To: <129431@nixpkgs.nixlore.dev>
References: <129431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129431#issuecomment-874701247
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @ryantm is this an appropriate way to exclude it from nixpkgs-update? I interpret [ryantm/nixpkgs-update@`0c36c9b`/src/Skiplist.hs#L119](https://github.com/ryantm/nixpkgs-update/blob/0c36c9b59719e14c3ee02fa7019063425e422e70/src/Skiplist.hs#L119) this way but thought I'd check with you to make sure :)

As the author of that feature: yep, this is exactly how it's intended to be used.
