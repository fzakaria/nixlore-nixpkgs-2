From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] podman: add nvidia runtime support
Date: Wed, 06 Jan 2021 19:38:12 +0000
Message-ID: <108547.c755575197@nixpkgs.nixlore.dev>
In-Reply-To: <108547@nixpkgs.nixlore.dev>
References: <108547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108547#issuecomment-755575197
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In general is it possible to test basic GPU functionality on the nix build farm?

No, I don't think we're able to test this.

Now that the formatting changes are split out from the other changes I've noticed that you're probably using `nixfmt`, this file is already almost compliant with `nixpkgs-fmt`, it would only need one change.

Rather than ask you to redo this again I've reverted most of the formatting changes, squashed commits as needed and updated the commit messages to [follow our style](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes).
