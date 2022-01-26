From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: fix local privilege escalation in pkexec
Date: Wed, 26 Jan 2022 05:35:24 +0000
Message-ID: <156750.c1021883472@nixpkgs.nixlore.dev>
In-Reply-To: <156750@nixpkgs.nixlore.dev>
References: <156750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156750#issuecomment-1021883472
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any chance this can be backported to nixos-20.09 as well?

It wouldn't do much, the related hydra jobs have been discontinued. So there's no CI/CD which will bump the release branches.

https://status.nixos.org/
