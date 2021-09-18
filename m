From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-utils: fix vim-plug plugins
Date: Sat, 18 Sep 2021 09:32:52 +0000
Message-ID: <138349.c922248569@nixpkgs.nixlore.dev>
In-Reply-To: <138349@nixpkgs.nixlore.dev>
References: <138349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138349#issuecomment-922248569
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

very cool you could find the issue, I had dismissed this since the neovim.test.run_nvim_with_plug seemed to work. I think one better approach would be to remove `path ? ".",` from the buildVimPlugin function (it's easy enough to run as a postprocess) but I can do this later: best to fix the issue ASAP
