From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc_multi build input ignored
Date: Thu, 24 Dec 2020 18:01:43 +0000
Message-ID: <107504.c750936924@nixpkgs.nixlore.dev>
In-Reply-To: <107504@nixpkgs.nixlore.dev>
References: <107504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107504#issuecomment-750936924
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how `nix-shell -p` works:
https://github.com/NixOS/nix/blob/a93916b1905cd7b968e92cd94a3e4a595bff2e0f/src/nix-build/nix-build.cc#L266-L270
