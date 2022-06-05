From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyopenssl fails to build on aarch64-darwin
Date: Sun, 05 Jun 2022 20:47:01 +0000
Message-ID: <175875.c1146880829@nixpkgs.nixlore.dev>
In-Reply-To: <175875@nixpkgs.nixlore.dev>
References: <175875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175875#issuecomment-1146880829
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could the broken check be made conditional on the `system`? Right now this package is reported as broken for `x86_64-linux` systems too even though WX pages should work fine there.

EDIT: never mind – it seems that `flake check` is doing something weird in my setup… It is already marked as broken on darwin aarch64 only.
