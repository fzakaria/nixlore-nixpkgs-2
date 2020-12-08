From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: make services with DynamicUser depend on nscd
Date: Tue, 08 Dec 2020 19:51:45 +0000
Message-ID: <105354.c740932639@nixpkgs.nixlore.dev>
In-Reply-To: <105354@nixpkgs.nixlore.dev>
References: <105354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105354#issuecomment-740932639
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I created #106336 as an alternative

~I don't think it is an alternative but complementary.  We have 2 problems:~
* ~sometimes nscd is not started early enough:  #106336~
* ~when restarting nscd and a dynamic user services at the same time, it fails: either this PR or hacking nixos-rebuild (which is only a partial solution, as nixos-rebuild is not the only thing to restart services)~
