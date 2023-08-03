From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM stdenvs with LLD outside of pkgsLLVM
Date: Thu, 03 Aug 2023 01:01:11 +0000
Message-ID: <142901.c1663152070@nixpkgs.nixlore.dev>
In-Reply-To: <142901@nixpkgs.nixlore.dev>
References: <142901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142901#issuecomment-1663152070
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be surprising on Darwin if something that just needed a newer (or specific) version of clang also got lld in place of ld64. It would be nice if Darwin could use just lld, but it’s unfortunately not there yet.
