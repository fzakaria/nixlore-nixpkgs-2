From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages: how to include dynamic libraries only? (in a closure)
Date: Mon, 08 May 2023 06:42:56 +0000
Message-ID: <230616.c1537836590@nixpkgs.nixlore.dev>
In-Reply-To: <230616@nixpkgs.nixlore.dev>
References: <230616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230616#issuecomment-1537836590
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: #164141, #162607

---

#162607 addresses this issue but it was reverted in #178007; as @sternenseemann noted, we'd want to have LLVM install the static libraries in a separate location rather than moving them after the fact.
