From: "senges" <senges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pip broken with strict version check
Date: Thu, 27 Oct 2022 15:19:51 +0000
Message-ID: <198059.c1293695355@nixpkgs.nixlore.dev>
In-Reply-To: <198059@nixpkgs.nixlore.dev>
References: <198059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198059#issuecomment-1293695355
X-GitHub-Login: senges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed this is clearly a design mismatch between pip's way of locating pip executable and Nix way of installing tools.

I was digging a bit and I found an interesting issue which looks kinda related to my problem : https://github.com/pypa/pip/issues/5599

However, I will follow your suggestion and see how this issue can be addressed in pip implementation itself.
Will keep this thread up to date, might interest someone in the future as pip is a quite useful tool.

Thanks for you answer
