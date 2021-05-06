From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: add option execWheelOnly
Date: Thu, 06 May 2021 08:13:09 +0000
Message-ID: <121791.c833326307@nixpkgs.nixlore.dev>
In-Reply-To: <121791@nixpkgs.nixlore.dev>
References: <121791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121791#issuecomment-833326307
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's useful only if you worry about sudo having a flaw allowing non-wheel users to bypass its access controls.

Exactlty. CVE-2021-3156 was what motivated me to do this.

I also think about a server though where I don't want processes that don't have systemd's sandboxing (yet) to be able to gain root access in case of a vulnerability in both sudo and the running software.
