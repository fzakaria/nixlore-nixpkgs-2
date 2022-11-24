From: "shadaj" <shadaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvscode-server: 1.69.2 -> 1.73.1
Date: Thu, 24 Nov 2022 21:45:41 +0000
Message-ID: <201715.c1326853773@nixpkgs.nixlore.dev>
In-Reply-To: <201715@nixpkgs.nixlore.dev>
References: <201715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201715#issuecomment-1326853773
X-GitHub-Login: shadaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dguenther hmm, this is strange; I'd expect the `remove-node-download.patch` to have made sure that there is no Node download.

Also, the patch you made shouldn't have affected `x86_64-darwin`, right? Since the `nodedir` is only configured on Linux. So I think something a bit stranger might be going on, especially since things do seem to be building in CI.
