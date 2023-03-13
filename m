From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos 22.11: programs.bash.promptInit broken?
Date: Mon, 13 Mar 2023 14:09:43 +0000
Message-ID: <220984.c1466215349@nixpkgs.nixlore.dev>
In-Reply-To: <220984@nixpkgs.nixlore.dev>
References: <220984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220984#issuecomment-1466215349
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am speechless. I have spent two days trying to figure this out and only after one hour after asking for help I found the source of this.  The file editor was saving the configuration.nix in incorrect line encoding (CRLF instead of LF). Resaving fixed everything..
