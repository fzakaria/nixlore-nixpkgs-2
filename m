From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: remove 9p O_NOATIME patch
Date: Fri, 11 Mar 2022 11:09:58 +0000
Message-ID: <163632.r907078503@nixpkgs.nixlore.dev>
In-Reply-To: <163632@nixpkgs.nixlore.dev>
References: <163632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163632#pullrequestreview-907078503
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems like this could double the number of `open` calls, but I don't carry the burden of the patch, so :+1:

Reviewed-by: roberth <roberth@users.noreply.github.com>
