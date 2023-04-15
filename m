From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Sat, 15 Apr 2023 08:40:27 +0000
Message-ID: <226218.r1386370404@nixpkgs.nixlore.dev>
In-Reply-To: <226218@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#pullrequestreview-1386370404
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 226218` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- mlterm
- mlterm-wayland

For Darwin support, we need to disable Xorg and enable the quartz GUI toolkit.

***

Despite all my nitpickings and change requests, I am absolutely in support of this PR; this is great!
