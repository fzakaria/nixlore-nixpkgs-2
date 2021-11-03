From: "waves" <waves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libressl: 3.4.0 -> 3.4.1, libressl_3_2: 3.2.5 -> 3.2.7, fix generated pkg-config files
Date: Wed, 03 Nov 2021 03:22:32 +0000
Message-ID: <142232.c958628712@nixpkgs.nixlore.dev>
In-Reply-To: <142232@nixpkgs.nixlore.dev>
References: <142232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142232#issuecomment-958628712
X-GitHub-Login: waves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to be patching the tests. I don't have a Mac, but I'm pretty confident the issue is because the tests are interpreted by `/bin/sh`, which is present on NixOS (compatibility reasons?). If the tests used `/bin/bash` or something similar, I feel this would have shown up earlier. I've made a PR here: #144338.
