From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: allow specifying a protocol for a remote-builder when using `pkgs.nixUnstable`
Date: Mon, 26 Oct 2020 12:30:52 +0000
Message-ID: <100756.c716515775@nixpkgs.nixlore.dev>
In-Reply-To: <100756@nixpkgs.nixlore.dev>
References: <100756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100756#issuecomment-716515775
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of adding a `protocol` field, it might be better to add a `storeURL` field or something like that (as an alternative to `hostName`), to be fully general. Some remote builder protocols might not have a hostname (e.g. IIRC the AWS builder takes an SQS queue name).
