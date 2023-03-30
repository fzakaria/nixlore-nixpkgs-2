From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: 0.0.259 -> 0.0.260
Date: Thu, 30 Mar 2023 02:18:40 +0000
Message-ID: <223802.c1489587942@nixpkgs.nixlore.dev>
In-Reply-To: <223802@nixpkgs.nixlore.dev>
References: <223802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223802#issuecomment-1489587942
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would using the newer sdk fix the x86_64-darwin failure?

Doesn't seem to work. The issue was already present (https://github.com/NixOS/nixpkgs/issues/223252), we are just getting the errors now because tests were disabled. @ahirner had success building it on github actions, so it is probably better to keep the tests enabled so failure happens build time and hydra doesn't cache something bad. Not sure what impurity got in that might have caused this though
