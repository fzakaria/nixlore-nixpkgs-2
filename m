From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs is a mess
Date: Mon, 15 Feb 2021 21:13:29 +0000
Message-ID: <107539.c779450137@nixpkgs.nixlore.dev>
In-Reply-To: <107539@nixpkgs.nixlore.dev>
References: <107539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107539#issuecomment-779450137
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no reason why the staging step cannot happen in the same repository, instead of flake. In fact it already does – peti updates stuff on `haskell-updates` branch and only merges it to master when it passes certain level of QA. Python package set does the same in pull requests. The level of QA could be increased if we have more resources but that is completely orthogonal to breaking nixpkgs into flakes.
