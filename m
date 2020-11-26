From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcomix3: init at 20201123
Date: Thu, 26 Nov 2020 11:42:56 +0000
Message-ID: <104908.c734250568@nixpkgs.nixlore.dev>
In-Reply-To: <104908@nixpkgs.nixlore.dev>
References: <104908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104908#issuecomment-734250568
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just add stuff to `makeWrapperArgs`, which will be picked up by the Python wrapper. If you combine it with https://github.com/NixOS/nixpkgs/pull/104908#issuecomment-734236008, the python wrapper will also take the data from `wrapGAppsHook` so you will end up with just a single wrapper.

But yeah, it is a trade off between having nested wrappers and slightly more complicated package expressions.
