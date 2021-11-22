From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: enable some basic tests
Date: Mon, 22 Nov 2021 18:44:33 +0000
Message-ID: <144946.c975816244@nixpkgs.nixlore.dev>
In-Reply-To: <144946@nixpkgs.nixlore.dev>
References: <144946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144946#issuecomment-975816244
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently keeping this on the shelf until we've got 21.11 out the door. I think the next thing I need to look at is how to handle the unix socket path length problem that arises when the package's name is too long, i.e. the `qemu-host-cpu-only-for-vm-tests-6.1.0` variant.
