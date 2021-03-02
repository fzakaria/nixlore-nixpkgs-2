From: "SamirHafez" <SamirHafez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi: Add option to symlink dmenu
Date: Tue, 02 Mar 2021 16:39:53 +0000
Message-ID: <107146.c789043470@nixpkgs.nixlore.dev>
In-Reply-To: <107146@nixpkgs.nixlore.dev>
References: <107146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107146#issuecomment-789043470
X-GitHub-Login: SamirHafez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek 

> Requires a rebase. The previous change added a gappsWrapper which may mess/conflict with the symlink. Should it symlink the wrapped rofi?

I've rebased and tested locally and it still works.
Tried with linking the wrapper instead but I guess that doesn't work as the executable argument won't be named `dmenu` anymore so rofi won't try to emulate
