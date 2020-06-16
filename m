From: "dmrauh" <dmrauh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build simpy
Date: Tue, 16 Jun 2020 10:54:50 +0000
Message-ID: <90494.c644690481@nixpkgs.nixlore.dev>
In-Reply-To: <90494@nixpkgs.nixlore.dev>
References: <90494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90494#issuecomment-644690481
X-GitHub-Login: dmrauh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As stated under: https://nixos.wiki/wiki/Packaging/Python adding `propagatedBuildInputs = [ setuptools ];` fixes the `ModuleNotFoundError`. So now simpy is building and working as expected!
