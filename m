From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libical: fix cross-compilation
Date: Sat, 26 Sep 2020 02:18:18 +0000
Message-ID: <98818.c699275921@nixpkgs.nixlore.dev>
In-Reply-To: <98818@nixpkgs.nixlore.dev>
References: <98818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98818#issuecomment-699275921
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could very easily add this wherever gobject-introspection is non-essential (since it doesn't cross compile right now).
See https://github.com/NixOS/nixpkgs/pull/88222 (@Ericson2314), though upstream hasn't responded for 4 months which is very sad.
