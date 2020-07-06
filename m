From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: fixup awk references
Date: Mon, 06 Jul 2020 07:24:18 +0000
Message-ID: <92229.c654063038@nixpkgs.nixlore.dev>
In-Reply-To: <92229@nixpkgs.nixlore.dev>
References: <92229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92229#issuecomment-654063038
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More in general (doesn't have to be addressed in this PR), it seems like most of these `sed` invocations don't do anything special and could be replaced by `substituteInPlace`.
