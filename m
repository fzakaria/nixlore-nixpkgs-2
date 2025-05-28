From: "cassandracomar" <cassandracomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.streamLayeredImage produces wrong system paths
Date: Wed, 28 May 2025 18:02:08 +0000
Message-ID: <102962.c2917175622@nixpkgs.nixlore.dev>
In-Reply-To: <102962@nixpkgs.nixlore.dev>
References: <102962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102962#issuecomment-2917175622
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adminy that's because the derivation is built inside the nix sandbox. you can't reach the network directly. use [buildPythonApplication and friends](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#python-python) to build your python package.
