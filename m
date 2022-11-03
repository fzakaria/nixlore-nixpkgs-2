From: "raindev" <raindev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: git-promp.sh is not sourced
Date: Thu, 03 Nov 2022 21:49:27 +0000
Message-ID: <199046.c1302715036@nixpkgs.nixlore.dev>
In-Reply-To: <199046@nixpkgs.nixlore.dev>
References: <199046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199046#issuecomment-1302715036
X-GitHub-Login: raindev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for digging deeper into this, Theodore! I agree with your conclusion: it does look like the prompt script wasn't intended to be sourced automatically. I think the best way to approach this in NixOS would be to have a `programs.git.prompt.enable` option that would enable sourcing of the file.
