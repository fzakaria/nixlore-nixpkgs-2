From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at-spi2-core: fix build with clang 16
Date: Fri, 14 Jul 2023 23:11:07 +0000
Message-ID: <243537.c1636542807@nixpkgs.nixlore.dev>
In-Reply-To: <243537@nixpkgs.nixlore.dev>
References: <243537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243537#issuecomment-1636542807
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I submitted the patch upstream, moved `patches` to just after `src`, and used `fetchpatch` to pull the patch from the MR.
