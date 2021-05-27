From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add himalaya Vim plugin
Date: Thu, 27 May 2021 05:57:38 +0000
Message-ID: <124512.c849346697@nixpkgs.nixlore.dev>
In-Reply-To: <124512@nixpkgs.nixlore.dev>
References: <124512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124512#issuecomment-849346697
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I know I _need_ the `bin/himalaya` executable, but I'm not sure if `dependencies` will make sure I have access to it. I believe there's a test ran too that can fail if there's no `himalaya` to call.

```
Error detected while processing /nix/store/kph04n3sh49kpz0m9m4b3nnhgvkadlia-vimplugin-himalaya-0.3.2/share/vim-plugins/himalaya/plugin/himalaya.vim:
line    8:
E605: Exception not caught: Himalaya CLI not found, see https://github.com/soywod/himalaya#installation
```
