From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyahocorasick: fix build on Hydra (x86_64-darwin)
Date: Sun, 21 Nov 2021 14:13:27 +0000
Message-ID: <146838.c974824941@nixpkgs.nixlore.dev>
In-Reply-To: <146838@nixpkgs.nixlore.dev>
References: <146838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146838#issuecomment-974824941
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 146838` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.scancode-toolkit
- python39Packages.scancode-toolkit

  5 packages built:

- checkov
- detect-secrets (python39Packages.detect-secrets)
- python38Packages.detect-secrets
- python38Packages.pyahocorasick
- python39Packages.pyahocorasick
