From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_latest: 14 -> 15
Date: Fri, 14 Apr 2023 12:50:48 +0000
Message-ID: <213202.c1508458101@nixpkgs.nixlore.dev>
In-Reply-To: <213202@nixpkgs.nixlore.dev>
References: <213202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213202#issuecomment-1508458101
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the delay; I'm okay with pinning Swift to LLVM14 and moving on.

@RaitoBezarius I won't be able to update this branch til tonight; feel free to retarget/update this PR. I think the merge conflict should be easy to resolve too (`libcxx` changes from our other `llvmPackages_git` PRs).

---

@gloaming @K900 There are changes to `libclc` (moved to within `llvmPackages`) and `spirv-llvm-translator` (misc fixes) within; can y'all verify that these are okay?
