From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: nixos-rebuild test suite
Date: Fri, 25 Mar 2022 11:33:35 +0000
Message-ID: <165426.c1078932999@nixpkgs.nixlore.dev>
In-Reply-To: <165426@nixpkgs.nixlore.dev>
References: <165426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165426#issuecomment-1078932999
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It specifically doesn’t test nixos-rebuild, but the system activation, which is something the nixos-rebuild test suite shouldn’t test.
