From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: less footguns
Date: Mon, 14 Dec 2026 01:26:08 +0000
Message-ID: <495581.c7684543257@nixpkgs.nixlore.dev>
In-Reply-To: <495581@nixpkgs.nixlore.dev>
References: <495581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495581#issuecomment-7684543257
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understand that hibernation paired with ordering issues and force imports will cause corruption, but as other people pointed out, all you need for that is a check which prevents both from being enabled at the same time

Here's the references I have saved that say otherwise:
- "my advice was, is, and remains don't hibernate with ZFS"
  https://github.com/openzfs/zfs/issues/14118#issuecomment-1301576647
- "Maybe one more remark regarding just how brittle hibernation currently is [...]"
  https://github.com/openzfs/zfs/issues/260#issuecomment-982142240
  https://github.com/NixOS/nixpkgs/pull/208037#issuecomment-1575911390
