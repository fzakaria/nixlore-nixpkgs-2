From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: add pre and post start options
Date: Sat, 12 Jun 2021 00:41:54 +0000
Message-ID: <126479.c859970824@nixpkgs.nixlore.dev>
In-Reply-To: <126479@nixpkgs.nixlore.dev>
References: <126479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126479#issuecomment-859970824
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why am I not just writing something like the following instead?
```
systemd.services restic-backups-foo.serviceConfig.preStart = ''
  # write commands to run before here
'';

systemd.services restic-backups-foo.serviceConfig.postStart = ''
  # write commands to run after here
'';
```
