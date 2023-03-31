From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: patchelf chrome_crashpad_handler
Date: Fri, 31 Mar 2023 14:07:11 +0000
Message-ID: <223988.c1491981342@nixpkgs.nixlore.dev>
In-Reply-To: <223988@nixpkgs.nixlore.dev>
References: <223988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223988#issuecomment-1491981342
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm the one who noticed this issue, and I just tested this PR with `NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:johnrichardrinehart/nixpkgs/johnrichardrinehart/fix-postman-linker#postman` to confirm that it fixes the issue. This looks good to me, thank you!
