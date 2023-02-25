From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: allow any reasonable length of build ID
Date: Sat, 25 Feb 2023 23:56:54 +0000
Message-ID: <146275.c1445229799@nixpkgs.nixlore.dev>
In-Reply-To: <146275@nixpkgs.nixlore.dev>
References: <146275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146275#issuecomment-1445229799
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally prefer the alternative approach #218301 to make `ld.ldd` produce SHA1. This fits more with our existing infrastructures, and looks cleaner to me.
