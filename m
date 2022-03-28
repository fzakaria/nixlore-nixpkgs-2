From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add `wait-online` options
Date: Mon, 28 Mar 2022 23:17:46 +0000
Message-ID: <166142.r923852424@nixpkgs.nixlore.dev>
In-Reply-To: <166142@nixpkgs.nixlore.dev>
References: <166142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166142#pullrequestreview-923852424
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

might it make sense to split the options into two sections, one that applies to all interfaces and one that applies to individual interfaces? the acme module uses this scheme for configuring certificate properties and seems possibly useful here, eg to configure that a wired interface should be online quickly while a wireless one may take a while.
