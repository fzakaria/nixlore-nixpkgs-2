From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-docs: when to prefer passthru.tests over installCheckPhase
Date: Sun, 18 Apr 2021 10:33:28 +0000
Message-ID: <119731.c821970131@nixpkgs.nixlore.dev>
In-Reply-To: <119731@nixpkgs.nixlore.dev>
References: <119731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119731#issuecomment-821970131
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... ofborg will run the tests for derivations that it builds. That issue seems to say ofbord usually checks derivations it doesn't build at least evaluate correctly, but that that doesn't work for passthru derivations.

Yes.

It's easy it overlook and people would assume a ✅  from `ofborg` means that it's okay and nobody notices until it fails on Hydra.
