From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa-git
Date: Thu, 24 Mar 2022 22:50:07 +0000
Message-ID: <165636.c1078456056@nixpkgs.nixlore.dev>
In-Reply-To: <165636@nixpkgs.nixlore.dev>
References: <165636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165636#issuecomment-1078456056
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought it was a case of just switching the source to master and building that

Well, essentially it is exactly that.

Just that because nix package builds are meant to be reproducible they necessarily ripply through the entire dependency chain, you'll have to rebuild all the dependent packages that you have installed, too. Depending on your set of installed packages and your system specs that can be a matter of 15 minutes or one of 3+ hours.

On the upside it all happens automatically so if you have a less fancy PC you can kick off the rebuild and go to sleep (or work/school if you don't need that PC for those) and assuming the builds all pass it'll be ready when you get back.
