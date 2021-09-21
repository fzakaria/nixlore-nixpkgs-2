From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: unbreak on darwin
Date: Tue, 21 Sep 2021 09:15:07 +0000
Message-ID: <138783.c923791014@nixpkgs.nixlore.dev>
In-Reply-To: <138783@nixpkgs.nixlore.dev>
References: <138783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138783#issuecomment-923791014
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI seems to run into a failure on the tests

libX11 is part of `xorg`, I wonder if we could wrapProgram maybe ? Or perhaps just adding it to the buildInputs might work. Not sure about the last one.
