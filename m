From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: Cannot run nixos-rebuild switch
Date: Wed, 09 Sep 2020 12:16:01 +0000
Message-ID: <97433.c689523373@nixpkgs.nixlore.dev>
In-Reply-To: <97433@nixpkgs.nixlore.dev>
References: <97433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97433#issuecomment-689523373
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if there are two separate (but perhaps related issues) at play here.

My error is specific to the call to `bootctl status`, which as far as I can tell means that the switch will not be completed. 

As far as my surface-level understand of `nixos-rebuild`, this error means that nothing will be updated and the old config will continue to be used.

The error @afreakk gets is in `bootctl update` seems a bit more serious. This might also be related to @alexbakker's problem with not being able to boot.
