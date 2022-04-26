From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openalSoft: 1.21.1 -> 1.22.0
Date: Tue, 26 Apr 2022 23:32:32 +0000
Message-ID: <170535.c1110346466@nixpkgs.nixlore.dev>
In-Reply-To: <170535@nixpkgs.nixlore.dev>
References: <170535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170535#issuecomment-1110346466
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you determine the patch is obsolete?

I tried just changing the version, and the build failed, saying there's no such file to patch. I tried grepping for the relevant info in the failed build dir but found no more occurrences of `@OUT@`.

I've tried running the binaries and they worked fine. However I haven't tested the rest of the dependents (nixpkgs-review closure was about 60G).

I will try to fix it if the patch is still needed.
