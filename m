From: "jtcoolen" <jtcoolen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonvpn-cli: 2.2.4 -> 2.2.6
Date: Thu, 21 Jan 2021 17:00:45 +0000
Message-ID: <110340.c764793717@nixpkgs.nixlore.dev>
In-Reply-To: <110340@nixpkgs.nixlore.dev>
References: <110340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110340#issuecomment-764793717
X-GitHub-Login: jtcoolen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 110340` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 1 package marked as broken and skipped:

Indeed, protonvpn-cli targets linux; `platforms.linux` should be set rather than `unix`. Can you make this change @SCOTT-HAMILTON, please? Do not hesitate to add yourself to the maintainers' list.
