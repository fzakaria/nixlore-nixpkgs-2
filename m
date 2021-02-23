From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: fix wrong localstatedir
Date: Tue, 23 Feb 2021 13:22:21 +0000
Message-ID: <114017.c784199118@nixpkgs.nixlore.dev>
In-Reply-To: <114017@nixpkgs.nixlore.dev>
References: <114017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114017#issuecomment-784199118
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here you go https://gist.github.com/sorki/01da186d0b07b00aa6427e5929698fc9

I've had to remove `-l /var/run/qga.log` as that hides the error output to file.
