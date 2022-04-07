From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: Add onSuccess module option for units
Date: Thu, 07 Apr 2022 08:11:13 +0000
Message-ID: <167550.r934651640@nixpkgs.nixlore.dev>
In-Reply-To: <167550@nixpkgs.nixlore.dev>
References: <167550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167550#pullrequestreview-934651640
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have a conflict with 9bc093b30a3ab38f9e5b30a132b08a9fd9b27ade, the `unitConfig` generator has been moved to `systemd-lib`.

Apart from that, LGTM. I'll merge this once you rebase the PR.
