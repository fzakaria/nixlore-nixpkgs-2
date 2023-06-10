From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: install-grub.pl fails when / is tmpfs
Date: Sat, 10 Jun 2023 23:48:07 +0000
Message-ID: <94210.c1585862843@nixpkgs.nixlore.dev>
In-Reply-To: <94210@nixpkgs.nixlore.dev>
References: <94210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94210#issuecomment-1585862843
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A properly configured tmpfs-as-root system will not run into this issue, so the problem is going to be based in the way the machine was configured. This issue sort of looks abandoned since it's been most of a year with no response, so I'm going to close it, but if you want to re-open and post the config that exhibits this issue, I can give it a look.
