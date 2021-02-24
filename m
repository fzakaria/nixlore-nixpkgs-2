From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zs-apc-spdu-ctl: init at 0.0.2
Date: Wed, 24 Feb 2021 22:19:03 +0000
Message-ID: <114283.c785422324@nixpkgs.nixlore.dev>
In-Reply-To: <114283@nixpkgs.nixlore.dev>
References: <114283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114283#issuecomment-785422324
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure how to wrap the configuration in Nix. The config file format (`/etc/zs-apc-spdu.conf`) is as follows:
```
apc 192.168.0.100

:host1
host 192.168.0.1
outlets 2

:host2
host 192.168.0.2
outlets 3 4
```
