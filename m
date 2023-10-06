From: "jcgruenhage" <jcgruenhage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable ldns
Date: Fri, 06 Oct 2023 20:57:29 +0000
Message-ID: <259459.c1751395337@nixpkgs.nixlore.dev>
In-Reply-To: <259459@nixpkgs.nixlore.dev>
References: <259459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259459#issuecomment-1751395337
X-GitHub-Login: jcgruenhage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few links that might be useful for reasoning about this:
 - https://github.com/openssh/openssh-portable/blob/master/configure.ac#L1652-L1681, the section upstream talking about `--with-ldns`
 - https://github.com/Homebrew/homebrew-core/blob/master/Formula/o/openssh.rb#L83, which shows that homebrew is setting that flag. Referencing because ssh installed from homebrew worked and ssh installed from nixpkgs didn't work
 - https://github.com/void-linux/void-packages/blob/master/srcpkgs/openssh/template#L14, showing that void linux is also setting that flag. Referencing because I was previously using void linux on my work device before getting a macbook, and it also worked there.
