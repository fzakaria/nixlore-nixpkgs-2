From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] persistent-evdev: init at unstable-2022-01-14
Date: Mon, 25 Jul 2022 19:10:00 +0000
Message-ID: <163226.c1194501757@nixpkgs.nixlore.dev>
In-Reply-To: <163226@nixpkgs.nixlore.dev>
References: <163226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163226#issuecomment-1194501757
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lodi 

> root: the script needs to write to /dev/uinput, which is root:root 600. Let me know if there's a way to do this without root.

I find this PR when I am making a similar one. You don't have to run as root to write `/dev/uinput`. You can check my [PR][1] for how to do that. You may also be interested in those hardening options.

[1]: https://github.com/NixOS/nixpkgs/pull/182756
