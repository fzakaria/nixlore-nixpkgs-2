From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libxfs in environment.systemPackages does not provide mkfs.xfs(1) in PATH
Date: Sun, 05 Mar 2023 08:08:37 +0000
Message-ID: <168843.c1455020417@nixpkgs.nixlore.dev>
In-Reply-To: <168843@nixpkgs.nixlore.dev>
References: <168843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168843#issuecomment-1455020417
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is no longer an issue -- nix-locate (I'm guessing that's what suggests libfs) gives xfsprogs instead of libxfs. Can you confirm if this issue is still happening?
