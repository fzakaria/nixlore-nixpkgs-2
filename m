From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia failed to build for linux-5.10.11
Date: Wed, 03 Feb 2021 21:46:21 +0000
Message-ID: <111727.c772845843@nixpkgs.nixlore.dev>
In-Reply-To: <111727@nixpkgs.nixlore.dev>
References: <111727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111727#issuecomment-772845843
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can import any module you want into your configuration. See https://nixos.org/manual/nixos/stable/index.html#sec-importing-modules

But to replace a module you need to take an additional step. See the section following the one linked above.

Alternatively, if you're using the nvidia driver like this: `services.xserver.videoDrivers = [ "nvidia" ];` then you can change it to this: `services.xserver.videoDrivers = [ "nvidiaBeta" ];`
