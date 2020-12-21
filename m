From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rdkit: init at 2020.09.3
Date: Mon, 21 Dec 2020 15:23:13 +0000
Message-ID: <107268.c749029168@nixpkgs.nixlore.dev>
In-Reply-To: <107268@nixpkgs.nixlore.dev>
References: <107268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107268#issuecomment-749029168
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Looks like I'm still hitting an ofborg failure, where the `builtins.fetchTarball` (one of the `srcs`) won't pull down in restricted mode.~

Fixed w/ force push.
