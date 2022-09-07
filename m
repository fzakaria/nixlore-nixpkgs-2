From: "penglei" <penglei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/boot: disk partition temporary mounting leaked
Date: Wed, 07 Sep 2022 02:54:51 +0000
Message-ID: <187072.c1238849653@nixpkgs.nixlore.dev>
In-Reply-To: <187072@nixpkgs.nixlore.dev>
References: <187072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187072#issuecomment-1238849653
X-GitHub-Login: penglei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This Issue is another problem: when `findiso` and `copytoram` are working together, stage-1-init should bootstrap an in-memory NixOS installer and should not continue to occupy the device where the file specified by findiso is located.
