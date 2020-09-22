From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "/dev/fd/62: No such file or directory" in init script on nixos-unstable(-small)
Date: Tue, 22 Sep 2020 15:51:52 +0000
Message-ID: <97383.c696810014@nixpkgs.nixlore.dev>
In-Reply-To: <97383@nixpkgs.nixlore.dev>
References: <97383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97383#issuecomment-696810014
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce in a VM and on my machine.

Ignore everything below the fd error -- screenshot was taken from another issue, before I was able to build a VM myself. (EDIT: I've uploaded my own screenshot sans the JSON and `chown` errors, to make things clearer.)

I'm going to try to bisect systemd soon, but it'll probably take a while, especially given how many patches there are that could fail to apply :P
