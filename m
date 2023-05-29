From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix build of some GUI apps when cudaSupport is enabled
Date: Mon, 29 May 2023 16:19:57 +0000
Message-ID: <234731.c1567322869@nixpkgs.nixlore.dev>
In-Reply-To: <234731@nixpkgs.nixlore.dev>
References: <234731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234731#issuecomment-1567322869
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 234731 --extra-nixpkgs-config '{ cudaCapabilities = [ "8.6" ]; cudaSupport = true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- pixinsight

  5 packages built:

- digikam
- libsForQt5.kdenlive
- libsForQt5.mlt
- libsForQt5.mlt.dev
- shotcut

EDIT: the one failure is irrelevant, it's something relying on `nix-prefetch-url`
