From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --use-remote-sudo fails with sudo error
Date: Sat, 09 Jul 2022 21:06:57 +0000
Message-ID: <118655.c1179606777@nixpkgs.nixlore.dev>
In-Reply-To: <118655@nixpkgs.nixlore.dev>
References: <118655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118655#issuecomment-1179606777
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My workaround to 

> sudo: a terminal is required to read the password

was to use `--target-host root@IP`, not ideal, but it worked.
