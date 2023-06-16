From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim/wrapper.nix bug, wrapperArgs applied twice to makeWrapper
Date: Fri, 16 Jun 2023 17:52:56 +0000
Message-ID: <231172.c1595046394@nixpkgs.nixlore.dev>
In-Reply-To: <231172@nixpkgs.nixlore.dev>
References: <231172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231172#issuecomment-1595046394
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what's your config like, you should be allowed 10 --cmd so that's weird. Are you on stable-23.05 ?

It's an elaborate recursively wrapped custom build... It might have been close to 10 -c's or --cmd's easily and a few duplicated ones pushed me over 🙂 . I had to roll back to restore the config temporarily and can't reproduce it right now. I'll get back to you when I try again.
