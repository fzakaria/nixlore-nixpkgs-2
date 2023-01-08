From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: add option "restrictNetwork"
Date: Sun, 08 Jan 2023 13:09:04 +0000
Message-ID: <200225.r1239780413@nixpkgs.nixlore.dev>
In-Reply-To: <200225@nixpkgs.nixlore.dev>
References: <200225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200225#pullrequestreview-1239780413
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you add a vm test with three nodes, for example
 - `client`
 - `server`
 - `restricted`

`client` and `restricted` should execute the same code, but on `client` it succeeds, whereas on `restricted` it does not.
