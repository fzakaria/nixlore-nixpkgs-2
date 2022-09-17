From: "colin-heffernan" <colin-heffernan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim opt packages are put in start directory
Date: Sat, 17 Sep 2022 23:46:58 +0000
Message-ID: <191614.c1250156873@nixpkgs.nixlore.dev>
In-Reply-To: <191614@nixpkgs.nixlore.dev>
References: <191614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191614#issuecomment-1250156873
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a test written and I think I found where optional is set, but I don't know why it's failing. It uses lib.partition to split the list of plugins on whether they are optional, but for some reason they still all get put into start in genPlugin.

EDIT: @teto Is there any way for me to print the lists of optional and non-optional plugins to the console? I want to check where the process is failing.
