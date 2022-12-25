From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim uv_dlopen cannot open libstdc++
Date: Sun, 25 Dec 2022 21:42:13 +0000
Message-ID: <207003.c1364741998@nixpkgs.nixlore.dev>
In-Reply-To: <207003@nixpkgs.nixlore.dev>
References: <207003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207003#issuecomment-1364741998
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also having this issue. Solved it by explicitly setting LD_LIBRARY_PATH in my neovim wrapper. See https://github.com/Sciencentistguy/nixfiles/blob/a3adfece4d4c2caf1686c6899b2958e2ed0a7014/home/core/neovim/neovim.nix#L68
