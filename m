From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: Add `meta.pkgConfigModules` to a few packages
Date: Tue, 07 Feb 2023 14:11:30 +0000
Message-ID: <215056.c1420839813@nixpkgs.nixlore.dev>
In-Reply-To: <215056@nixpkgs.nixlore.dev>
References: <215056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215056#issuecomment-1420839813
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`validatePkgConfig` is orthogonal to this; I rather not start adding yet as that will require lots of rebuilds. I rather get all these converted and then do `validatePkgConfig` on `staging`.

(I don't really like extra testing in the main build anyways because it adds latency for no good reason. Embrace parallelism; embrace finer-grained derivations.)
