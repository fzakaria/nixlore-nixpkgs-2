From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS modules: Secrets provided in arguments are exposed to unprivileged users
Date: Mon, 24 Jan 2022 19:24:11 +0000
Message-ID: <156400.c1020460170@nixpkgs.nixlore.dev>
In-Reply-To: <156400@nixpkgs.nixlore.dev>
References: <156400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156400#issuecomment-1020460170
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it certainly not the greatest idea to hot wire processes with secrets injected into Environment Variables.

However, a work around would be to limit normal users from actually seeing other users processes at all.

https://www.cyberciti.biz/faq/linux-hide-processes-from-other-users/

Unfortunately You'll find many upstream projects think it's okay to pass sensitive stuff on the command line.
