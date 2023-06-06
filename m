From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.builder: provide NixOS module options for macos-builder.nix
Date: Tue, 06 Jun 2023 07:53:27 +0000
Message-ID: <224479.c1578118792@nixpkgs.nixlore.dev>
In-Reply-To: <224479@nixpkgs.nixlore.dev>
References: <224479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224479#issuecomment-1578118792
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for being off-topic.

The documentation of `darwin.builder` has been placing at the wrong part of the Nixpkgs manual while working on #234651. The current `Builders` part is about Nix expression functions that produce derivations but not about remote builders.

I opened an issue #235858 to track this, but couldn't find a maintainer to tag due to the lack of `pkgs.darwin.builder.meta.maintainers`.

BTW, #234651 will rename the `Builder` part to `Build helpers` to avoid similar confusion. The file paths are kept unchanged so far to avoid breaking other PRs.
