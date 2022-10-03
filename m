From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] armv6 fixes
Date: Mon, 03 Oct 2022 08:48:25 +0000
Message-ID: <193492.c1265127234@nixpkgs.nixlore.dev>
In-Reply-To: <193492@nixpkgs.nixlore.dev>
References: <193492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193492#issuecomment-1265127234
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed one more issue: x265 didn't detect cross compilation and the check for NEON was completely broken.
