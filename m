From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eli: add missing tk build input
Date: Tue, 28 Sep 2021 16:52:22 +0000
Message-ID: <139566.c929404569@nixpkgs.nixlore.dev>
In-Reply-To: <139566@nixpkgs.nixlore.dev>
References: <139566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139566#issuecomment-929404569
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tk should already be included with the `--with-tcltk` configure flag. I bisected this issue to 98b8fc35791d1883cc8e43c755507a712f8c40c4 and found the root cause. See #139783.

Thanks for bringing this to my attention :) I'll close this PR since the change won't be necessary after #139783.
