From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: use qemu_kvm
Date: Fri, 26 Nov 2021 12:55:47 +0000
Message-ID: <144106.c979958951@nixpkgs.nixlore.dev>
In-Reply-To: <144106@nixpkgs.nixlore.dev>
References: <144106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144106#issuecomment-979958951
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I missed the fact that this test is just very flaky

Indeed. These tests have caused trouble in the past, when the script was even more flaky. IMHO, they're nice to have, but they shouldn't block the channel.
