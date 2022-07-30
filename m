From: "ylh" <ylh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: use built-in ./INSTALL
Date: Sat, 30 Jul 2022 11:06:54 +0000
Message-ID: <183949.c1200138219@nixpkgs.nixlore.dev>
In-Reply-To: <183949@nixpkgs.nixlore.dev>
References: <183949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183949#issuecomment-1200138219
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appear to be failing the EditorConfig check due to a very intentional tab fed to `ed`; it's meant to make the edit to `./INSTALL` consistent with the rest of the script. I'll just smuggle it in by shoving something that evaluates to empty in front of it.
