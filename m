From: "arbv" <arbv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support Clover as a boot loader
Date: Thu, 28 Jul 2022 18:41:58 +0000
Message-ID: <124132.c1198507297@nixpkgs.nixlore.dev>
In-Reply-To: <124132@nixpkgs.nixlore.dev>
References: <124132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124132#issuecomment-1198507297
X-GitHub-Login: arbv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possible to install Clover manually and then [chainload sytemd-boot](https://wiki.archlinux.org/title/Clover#chainload_systemd-boot) (which is natively supported by NixOS).
