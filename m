From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb_{10, 11}: polish the cmakeFlags
Date: Fri, 16 Oct 2020 17:35:02 +0000
Message-ID: <100070.c710283316@nixpkgs.nixlore.dev>
In-Reply-To: <100070@nixpkgs.nixlore.dev>
References: <100070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100070#issuecomment-710283316
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know a (Rust) program that uses `lldb.so`, but it will never care. If other C++ programs want to link against it that in a way that RTTI would become advantageous, I would say let's enable. Otherwise it just increases `.so` sizes.
