From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311: 3.11.0a7 -> 3.11.0b3
Date: Wed, 08 Jun 2022 12:55:05 +0000
Message-ID: <173998.c1149878477@nixpkgs.nixlore.dev>
In-Reply-To: <173998@nixpkgs.nixlore.dev>
References: <173998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173998#issuecomment-1149878477
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be an SDK issue. If I use the 11.0 SDK `stdenv` from #176661, beta 3 builds on x86_64-darwin. The official Python releases support back to 10.9, but I don’t know how they are building those binaries.
