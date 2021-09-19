From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdnf: switch back to default stdenv.
Date: Sun, 19 Sep 2021 16:05:25 +0000
Message-ID: <138540.c922497229@nixpkgs.nixlore.dev>
In-Reply-To: <138540@nixpkgs.nixlore.dev>
References: <138540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138540#issuecomment-922497229
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that appeared not to work.  Can I get it to work like this?

@OfBorg build libdnf.override{stdenv=clangStdenv;}
