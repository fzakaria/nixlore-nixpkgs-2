From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "Add mingwW64-llvm cross-system.""
Date: Tue, 31 May 2022 18:31:32 +0000
Message-ID: <173498.c1142511799@nixpkgs.nixlore.dev>
In-Reply-To: <173498@nixpkgs.nixlore.dev>
References: <173498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173498#issuecomment-1142511799
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we definitely can't apply libtool patches that have been rejected upstream and cause incorrect behavior in some cases. If they are indeed required for mingw64-llvm cross, we should make them conditional to that platform. Unfortunately this means someone needs to keep an eye on cross-trunk whenever libtool is updated.
