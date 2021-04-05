From: "plabadens" <plabadens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] free42: add desktop item
Date: Mon, 05 Apr 2021 17:05:11 +0000
Message-ID: <118468.c813507449@nixpkgs.nixlore.dev>
In-Reply-To: <118468@nixpkgs.nixlore.dev>
References: <118468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118468#issuecomment-813507449
X-GitHub-Login: plabadens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure what's the best way of exposing `free42dec` and `free42bin` in desktop items. Would it make sense to add two package options and allow users to select which binaries to build? In that case we'd have one desktop item for each variant. On the other hand, I would assume most users don't need `free42bin`, as precision is more important than performance in a calculator app.

@AndersonTorres what do you think is preferable?
