From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to start, wrong permissions on bootstrap.tar.xz
Date: Sat, 07 Oct 2023 13:25:46 +0000
Message-ID: <251811.c1751712845@nixpkgs.nixlore.dev>
In-Reply-To: <251811@nixpkgs.nixlore.dev>
References: <251811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251811#issuecomment-1751712845
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-opening this because the hardcoded `~/.local/share/Steam` appears to be specific to certain environments - even if `XDG_DATA_HOME` is not changed.
