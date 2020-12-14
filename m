From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-container: fix `nixpkgs` container options being ignored
Date: Mon, 14 Dec 2020 20:39:11 +0000
Message-ID: <106767.c744696659@nixpkgs.nixlore.dev>
In-Reply-To: <106767@nixpkgs.nixlore.dev>
References: <106767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106767#issuecomment-744696659
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you (very quickly) elaborate on what else it does affect? I don't see any other effects besides choosing the NixOS modules used for container evaluation.

What do you think about calling it `nixpkgs`, with description `A path to the nixpkgs that are used for evaluating the container`?
