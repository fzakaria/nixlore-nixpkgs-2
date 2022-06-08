From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoman: disable failing test and unmark broken for darwin
Date: Wed, 08 Jun 2022 21:32:43 +0000
Message-ID: <176956.c1150435882@nixpkgs.nixlore.dev>
In-Reply-To: <176956@nixpkgs.nixlore.dev>
References: <176956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176956#issuecomment-1150435882
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was failing to build on hydra: https://hydra.nixos.org/job/nixpkgs/trunk/todoman.x86_64-darwin. Not sure about aarch64-darwin.

<s>Meh, looking at the log it's some timeout that's hit, maybe you could patch that timeout to be longer?</s>

Consider disabling the failing test :)
