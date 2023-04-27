From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: remove crimes
Date: Thu, 27 Apr 2023 02:29:18 +0000
Message-ID: <228410.r1403080698@nixpkgs.nixlore.dev>
In-Reply-To: <228410@nixpkgs.nixlore.dev>
References: <228410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228410#pullrequestreview-1403080698
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> If $XDG_RUNTIME_DIR is not set applications should fall back to a replacement directory with similar capabilities and print a warning message. Applications should use this directory for communication and synchronization purposes and should not place larger files in it, since it might reside in runtime memory and cannot necessarily be swapped out to disk. 

At least the spec allows XDG_RUNTIME_DIR to be unset, and I failed to find the code handling it now in tdesktop. Let's give it a try.

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
