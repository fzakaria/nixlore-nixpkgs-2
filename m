From: "nshalman" <nshalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubevirt: init at 0.41.0
Date: Fri, 04 Jun 2021 15:41:09 +0000
Message-ID: <125561.c854823847@nixpkgs.nixlore.dev>
In-Reply-To: <125561@nixpkgs.nixlore.dev>
References: <125561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125561#issuecomment-854823847
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice have the version in the output. Could you please check if it possible to adjust `ldflags` (usually the Makefile contains hints)?

They appear to use some sort of complex Dockerized Bazel build: https://github.com/kubevirt/kubevirt/blob/master/Makefile

We could also download and package their official binaries because it's written in Go...

I'll see if I can figure out where the version information is supposed to come from.

Thanks everyone for the reviews!
