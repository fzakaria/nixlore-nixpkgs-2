From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [20.09] chromium: 89.0.4389.128 -> 90.0.4430.85
Date: Thu, 22 Apr 2021 12:03:13 +0000
Message-ID: <119551.c824779202@nixpkgs.nixlore.dev>
In-Reply-To: <119551@nixpkgs.nixlore.dev>
References: <119551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119551#issuecomment-824779202
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petabyteboy huge thanks for handling this! Feel free to merge #120196 and #120198 (LLVM 12 was specifically backported for Chromium so no additional testing is required) or if you want me to review/merge them I can also do so after running `@GrahamcOfBorg build llvmPackages_12`.

Also a quick note that #120056 is not yet in this PR (I can already add it if you want) but if this version builds that update shouldn't cause any issues. Anyway, just let me know if I should review/merge/cherry-pick anything and feel free to make any Chromium / LLVM 12 changes you want.
