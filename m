From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2-cutter: Allow to use Python plugins
Date: Thu, 19 Nov 2020 00:12:19 +0000
Message-ID: <101571.c730037568@nixpkgs.nixlore.dev>
In-Reply-To: <101571@nixpkgs.nixlore.dev>
References: <101571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101571#issuecomment-730037568
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not have time to invest into making plugins requiring python libraries work (especially given that in the current state of `Pyside`, only one plugin at a time can be used...).

However, I felt this is already a significant enough improvement from the current `Cutter` in `nixpkgs`.

@Mic92 , I rebased / squashed your commit for a cleaner history. Thanks a lot for your help!
