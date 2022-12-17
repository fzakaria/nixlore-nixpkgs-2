From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: `ensure`-style options in NixOS modules
Date: Sat, 17 Dec 2022 23:58:12 +0000
Message-ID: <206467.c1356506815@nixpkgs.nixlore.dev>
In-Reply-To: <206467@nixpkgs.nixlore.dev>
References: <206467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206467#issuecomment-1356506815
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ensure` smacks of _convergent_ configuration management. NixOS is special because it describes what is.

I agree that on the user-facing side of NixOS we should try to avoid convergent options where possible.
`mutableUsers` shows that we can make convergent logic behave declaratively. I don't know how we got there, but I suspect that a lot of trial, error and contributions were involved. It would be great for NixOS to offer both a conceptual and technical framework to support the mixing of declaratively managed data and live data.
