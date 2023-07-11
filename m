From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Tue, 11 Jul 2023 15:17:00 +0000
Message-ID: <217229.c1631020379@nixpkgs.nixlore.dev>
In-Reply-To: <217229@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#issuecomment-1631020379
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've added a requirement to specify `lockFile` and `manifestFile` (as sources) in the `buildZigmodPackage` function. This way, we can avoid unnecessary builds of the fixed-output derivations for dependencies.

but name still contains version, so the FOD hash would still be wrong, we just wouldn't notice it, right?
