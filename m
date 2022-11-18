From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmitool: 1.8.18 -> 1.8.19
Date: Fri, 18 Nov 2022 01:45:46 +0000
Message-ID: <201171.c1319441857@nixpkgs.nixlore.dev>
In-Reply-To: <201171@nixpkgs.nixlore.dev>
References: <201171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201171#issuecomment-1319441857
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The static parameter didn't work anymore anyway because it was added back in 2010 when static builds were done differently. `pkgsStatic.ipmitool` works perfectly. :smile:
