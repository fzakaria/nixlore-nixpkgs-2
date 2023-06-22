From: "pkern" <pkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: 1.46.6 -> 1.47.0
Date: Thu, 22 Jun 2023 18:58:20 +0000
Message-ID: <229454.c1603167736@nixpkgs.nixlore.dev>
In-Reply-To: <229454@nixpkgs.nixlore.dev>
References: <229454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229454#issuecomment-1603167736
X-GitHub-Login: pkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth: If you are lucky enough that you can unmount the filesystem, you can do `tune2fs -O ^orphan_file <fs>` with the *new* e2fsprogs and undo the damage.
