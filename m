From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: add `package` Option
Date: Thu, 11 May 2023 12:40:09 +0000
Message-ID: <231096.c1543925724@nixpkgs.nixlore.dev>
In-Reply-To: <231096@nixpkgs.nixlore.dev>
References: <231096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231096#issuecomment-1543925724
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry, @kai-tub^^
I was a bit in a hurry and overlooked the *First-time contributor* badge.

Welcome to nixpkgs nonetheless! :sweat_smile:
I can elaborate my reasoning behind each review suggestion, if you want. Just let me know :)

The one ofborg ci failure (https://logs.ofborg.org/?key=nixos/nixpkgs.231096&attempt_id=9f3810eb-cb86-4d71-82cd-bd2332d75984) should be unrelated to your change. That `aarch64-darwin` runner probably had a little hiccup, that's all:
```
error: cannot connect to socket at '/nix/var/nix/gc-socket/socket': No such file or directory
```
// rerun
@ofborg test vector

Not requesting a change, but just so you know in the future:
Next time you work on a nixos module (not nixpkgs package), refer to it using the `nixos/<name>` prefix instead[^1][^2] :)
E.g. `nixos/vector: add package option`

> I've followed https://nixos.org/manual/nixpkgs/stable/#submitting-changes-hotfixing-pull-requests and, according to it rebased on master and squashed my commits to the original commit.

Awesome! Thanks :)
The guidelines and manual(s) can be a bit confusing ¯\\\_(ツ)_/¯

[^1]: https://nixos.org/manual/nixpkgs/stable/#submitting-changes-making-patches
[^2]: https://github.com/NixOS/nixpkgs/blob/ffd4978ea9236687d0bf74c3758810eb7d592572/CONTRIBUTING.md#submitting-changes
