From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Mon, 19 Sep 2022 13:44:33 +0000
Message-ID: <191922.c1251041853@nixpkgs.nixlore.dev>
In-Reply-To: <191922@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#issuecomment-1251041853
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A note on the dependencies of this package: 

- The Karma server is written using Golang, but the server's frontend uses the NodeJS react framework. As a result, the `pkgs/servers/monitoring/karma` directory is a Frankenstein-esque mix of node dependencies and builds inside a golang builder.
- There are a LOT of node dependencies o_o
