From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mark flaky NixOS tests
Date: Tue, 28 Feb 2023 10:54:45 +0000
Message-ID: <216828.c1447969736@nixpkgs.nixlore.dev>
In-Reply-To: <216828@nixpkgs.nixlore.dev>
References: <216828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216828#issuecomment-1447969736
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd simply mark them as broken, so they won't get built by default.  I mean, what good is it to make Hydra run them all the time when we don't do anything with the result?
