From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] croc: 8.6.12 -> 9.1.0 (CVE-2021-31603)
Date: Wed, 28 Apr 2021 20:24:49 +0000
Message-ID: <121070.c828753837@nixpkgs.nixlore.dev>
In-Reply-To: <121070@nixpkgs.nixlore.dev>
References: <121070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121070#issuecomment-828753837
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Version 9 fixed the selection of public curve parameters, which was the CVE issue. 10 will bring further security improvements, but the CVE fix in 9 mandated a change in the protocol, hence the version bump here.
Release of croc 10 might require another backport, but we don't know yet.
