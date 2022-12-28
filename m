From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HIP: can't use GPU with official Tensorflow or PyTorch ROCM containers with Ryzen 5600G
Date: Wed, 28 Dec 2022 11:00:03 +0000
Message-ID: <207109.c1366564329@nixpkgs.nixlore.dev>
In-Reply-To: <207109@nixpkgs.nixlore.dev>
References: <207109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207109#issuecomment-1366564329
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to replicate with a fresh reboot.

Same result.

We got it :clinking_glasses: 

For the registry, whiterun is running https://github.com/lucasew/nixcfg/commit/d98b0e24a0e17527457badfa221cff630e53ac26 and I added the group definitions in the `bootstrap` node, so it propagates to all others.

![Captura de tela_2022-12-28_07-58-32](https://user-images.githubusercontent.com/15693688/209801795-aee35747-ee06-4380-a08c-e9d8b4dc2a5c.png)
