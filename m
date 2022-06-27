From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixosTests.virtualbox: fix
Date: Mon, 27 Jun 2022 03:11:15 +0000
Message-ID: <179235.c1166786013@nixpkgs.nixlore.dev>
In-Reply-To: <179235@nixpkgs.nixlore.dev>
References: <179235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179235#issuecomment-1166786013
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like @teutat3s, I also had success running this on a `AMD EPYC 7502P 32-Core Processor` after updating `virtualisation.qemu.options`.

It seems it's possible to just set `kvm64,svm=on,vmx=on` to get to work on both AMD and Intel?
