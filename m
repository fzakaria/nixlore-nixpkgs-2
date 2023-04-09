From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-driver: init at 1.30.1
Date: Sun, 09 Apr 2023 23:42:32 +0000
Message-ID: <223382.c1501239147@nixpkgs.nixlore.dev>
In-Reply-To: <223382@nixpkgs.nixlore.dev>
References: <223382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223382#issuecomment-1501239147
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The split into dedicated packages makes sense to me, however playwright-driver is still not functional regarding firefox and maybe even darwin as a whole as this seems untested :shrug:.
Please see [my explanation](https://github.com/NixOS/nixpkgs/pull/214939#issuecomment-1437195328). 
Does `playwright ff https://nixos.org` for you?

There is also https://github.com/NixOS/nixpkgs/pull/197899 which attempts to fix firefox so that it can be used with playwright.
