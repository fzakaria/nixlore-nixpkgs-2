From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: ssh-keygen fails if directory does not exist
Date: Tue, 09 Aug 2022 10:23:16 +0000
Message-ID: <185760.c1209197147@nixpkgs.nixlore.dev>
In-Reply-To: <185760@nixpkgs.nixlore.dev>
References: <185760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185760#issuecomment-1209197147
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, I have removed the creation of `/etc/ssh`. I also tested it in a VM and it still works, as expected ;)
