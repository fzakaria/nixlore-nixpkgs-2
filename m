From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: 2.1.0 -> 2.2.0
Date: Fri, 23 Oct 2020 21:37:16 +0000
Message-ID: <101432.c715601396@nixpkgs.nixlore.dev>
In-Reply-To: <101432@nixpkgs.nixlore.dev>
References: <101432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101432#issuecomment-715601396
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The Zstandard compression library is no longer required in order to build PDAL.

@sikmir This makes no difference for us; it is now _optional_ upstream but we still want it to have zstd support.
