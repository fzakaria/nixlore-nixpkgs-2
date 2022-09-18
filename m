From: "colin-heffernan" <colin-heffernan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim opt packages are put in start directory
Date: Sun, 18 Sep 2022 02:56:30 +0000
Message-ID: <191614.c1250179946@nixpkgs.nixlore.dev>
In-Reply-To: <191614@nixpkgs.nixlore.dev>
References: <191614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191614#issuecomment-1250179946
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think my test is slightly messed up. I manually checked the packpath and the test's plugin was in the `/opt/` folder. However, the test nvim couldn't see the packpath, so I assume that's the fault of the test being set up incorrectly.
