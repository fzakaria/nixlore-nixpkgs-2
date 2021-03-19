From: "xunam" <xunam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow vim_configurable to disable X11
Date: Fri, 19 Mar 2021 18:44:27 +0000
Message-ID: <116716.c803038056@nixpkgs.nixlore.dev>
In-Reply-To: <116716@nixpkgs.nixlore.dev>
References: <116716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116716#issuecomment-803038056
X-GitHub-Login: xunam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm all for testing new things and neovim is on my list. But according to `nix-tree`, the neovim package pulls 428MiB of dependencies, half of which for Ruby, the other half for both Python 3 and Python 2 (seriously?). Is there a way, by any chance, to configure neovim to avoid this bloat ?
