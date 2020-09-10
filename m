From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot-builder failing
Date: Thu, 10 Sep 2020 20:14:10 +0000
Message-ID: <97426.c690696306@nixpkgs.nixlore.dev>
In-Reply-To: <97426@nixpkgs.nixlore.dev>
References: <97426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97426#issuecomment-690696306
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yours definitely seems to be a separate issue, as you are not failing at `bootctl status`, but rather at the update/install stage. Could you post the output of:
```SYSTEMD_LOG_LEVEL=debug /nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/bin/bootctl --path=/boot install```
