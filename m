From: "pkern" <pkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: 1.46.6 -> 1.47.0
Date: Wed, 21 Jun 2023 21:31:26 +0000
Message-ID: <229454.c1601708842@nixpkgs.nixlore.dev>
In-Reply-To: <229454@nixpkgs.nixlore.dev>
References: <229454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229454#issuecomment-1601708842
X-GitHub-Login: pkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So one solution might be to backport the version and also disable the setting of the options. That would fix e2fsck to work with newer ext4 filesystems but not generate new incompatible filesystems.
