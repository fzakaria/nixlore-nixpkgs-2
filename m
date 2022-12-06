From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: fix hash
Date: Tue, 06 Dec 2022 10:17:43 +0000
Message-ID: <204756.c1339091457@nixpkgs.nixlore.dev>
In-Reply-To: <204756@nixpkgs.nixlore.dev>
References: <204756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204756#issuecomment-1339091457
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was alarmed to see a hash mismatch on a security package, so I diffed and attached the old and new source derivations. The previous change to wolfssl was in https://github.com/NixOS/nixpkgs/commit/f1f41c5da72593b9f69ffb894a1dbf238e059702, and indeed the version changes but the hash does not.

The update 5.5.3 was incomplete.
