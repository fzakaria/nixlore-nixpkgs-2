From: "povik" <povik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam -> use NixOS suid unix_chkpwd wrapper
Date: Fri, 05 Feb 2021 20:47:37 +0000
Message-ID: <106285.c774280202@nixpkgs.nixlore.dev>
In-Reply-To: <106285@nixpkgs.nixlore.dev>
References: <106285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106285#issuecomment-774280202
X-GitHub-Login: povik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems PAM already uses the suid wrapper, [there's a symbolic link](https://github.com/NixOS/nixpkgs/blob/6c30adbcb377ae2ffef46628a5c9f0bc57c9f5ab/pkgs/os-specific/linux/pam/default.nix#L37).
