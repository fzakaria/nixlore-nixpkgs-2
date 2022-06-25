From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xnotify: init at unstable-2022-02-18
Date: Sat, 25 Jun 2022 11:29:45 +0000
Message-ID: <178814.c1166262536@nixpkgs.nixlore.dev>
In-Reply-To: <178814@nixpkgs.nixlore.dev>
References: <178814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178814#issuecomment-1166262536
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hqurve I've changed my mind. I think the we should keep the `conf` argument since not all configuration options can be specified during runtime (e.g. colors and etc) and I think it that was the author's intention to allow users to modify `config.h` before compiling the program. Also, I think that for the user, `postPatch` is a less intuitive and much more cumbersome (you need to devise a patch or write a convoluted `sed`) method compared to just replacing a `config.h` file.
