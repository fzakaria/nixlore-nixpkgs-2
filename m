From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: handle new checksum types in initrd
Date: Mon, 05 Jul 2021 21:48:22 +0000
Message-ID: <126158.r699427148@nixpkgs.nixlore.dev>
In-Reply-To: <126158@nixpkgs.nixlore.dev>
References: <126158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126158#pullrequestreview-699427148
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks fine to be but I have no btrfs filesystem on which to test the changes.

Would it be possible to write (or highlight) a NixOS test that validates that this will allow booting with newer and older filesystems?

Reviewed-by: kevincox <kevincox@users.noreply.github.com>
