From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange kernel config merging behaviour
Date: Thu, 18 Feb 2021 20:47:16 +0000
Message-ID: <113612.c781624447@nixpkgs.nixlore.dev>
In-Reply-To: <113612@nixpkgs.nixlore.dev>
References: <113612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113612#issuecomment-781624447
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was already reported. This MR doesn't work but you can follow the linked issues https://github.com/NixOS/nixpkgs/pull/106395 
Bottomline is the default merging strategy is not a good idea after all. Someone proposed to remove it altogether. Maybe it's best to disable it by default but it risks to break a few configs so it needs some thought.
