From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-container: fix `nixpkgs` container options being ignored
Date: Mon, 14 Dec 2020 22:26:06 +0000
Message-ID: <106767.c744749599@nixpkgs.nixlore.dev>
In-Reply-To: <106767@nixpkgs.nixlore.dev>
References: <106767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106767#issuecomment-744749599
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you (very quickly) elaborate on what else it does affect? I don't see any other effects besides choosing the NixOS modules used for container evaluation.

Besides modules and packages, I had `lib` in mind: it might affect the result of the evaluation in different ways.

> What do you think about calling it nixpkgs, with description A path to the nixpkgs that are used for evaluating the container?

Good idea, it think it's more appropriate since the option is a path, `pkgs` has the connotation of attrset.
