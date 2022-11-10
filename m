From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firmware-updater: update hashes
Date: Thu, 10 Nov 2022 08:57:55 +0000
Message-ID: <200266.c1309966828@nixpkgs.nixlore.dev>
In-Reply-To: <200266@nixpkgs.nixlore.dev>
References: <200266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200266#issuecomment-1309966828
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hydra failures don't mention hash mismatch, but maybe update will still help.

There it depends on the order of execution.  `vendorHash` translates to a fixed-output derivation, so both successes and failures will get cached for anyone requesting the same hash (regardless of platform or anything else).
