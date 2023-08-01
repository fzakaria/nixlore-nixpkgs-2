From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsimd: Fix all test failures on all platforms
Date: Tue, 01 Aug 2023 13:44:35 +0000
Message-ID: <246546.c1660364212@nixpkgs.nixlore.dev>
In-Reply-To: <246546@nixpkgs.nixlore.dev>
References: <246546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246546#issuecomment-1660364212
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we have a choice, because the scipy for darwin requires that xsimd update, and this xsimd update requires those patches and these patches trigger the darwin rebuild.
