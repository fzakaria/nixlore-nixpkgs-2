From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: fix cross-compiling on darwin
Date: Wed, 22 Feb 2023 06:03:52 +0000
Message-ID: <216450.c1439484697@nixpkgs.nixlore.dev>
In-Reply-To: <216450@nixpkgs.nixlore.dev>
References: <216450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216450#issuecomment-1439484697
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yihuang Can you remove the `Update ...` from the commit message (and optionally the Co-authored-by trailer, I don't really think I deserve it for just fixing a small thing)?

> may I ask why some derivations don't need to include this prefix but still build succesfully?

Do you have an example in mind? I assume you mean when cross-compiling -- that does sound weird.
