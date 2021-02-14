From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.0.2 -> 2.0.3
Date: Sun, 14 Feb 2021 12:55:46 +0000
Message-ID: <112910.c778774167@nixpkgs.nixlore.dev>
In-Reply-To: <112910@nixpkgs.nixlore.dev>
References: <112910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112910#issuecomment-778774167
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't easily tell if the kernel compatibility changes are correct, but we should merge 2.0.3 ASAP because 2.0.2 has a serious data corruption issue: https://github.com/openzfs/zfs/issues/11474 https://github.com/openzfs/zfs/pull/11576
