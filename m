From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keyd: add `extraConfig` option
Date: Tue, 10 Oct 2023 16:05:58 +0000
Message-ID: <259549.c1755760410@nixpkgs.nixlore.dev>
In-Reply-To: <259549@nixpkgs.nixlore.dev>
References: <259549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259549#issuecomment-1755760410
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to generate this ini with your generator?

The comparison function will need to be a bit more complicated, but that should work yeah. As long as the order can always be determined automatically we can write code that does it for us :)
