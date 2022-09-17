From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Disable tests that fail on ZFS with formD normalization
Date: Sat, 17 Sep 2022 02:28:26 +0000
Message-ID: <191423.c1249980649@nixpkgs.nixlore.dev>
In-Reply-To: <191423@nixpkgs.nixlore.dev>
References: <191423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191423#issuecomment-1249980649
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no issues with merging this, but the commit message should probably be made more descriptive -- it doesn't fail universally with ZFS (I just checked on my machine without UTF-8 normalization enabled).

I'm going to take a look at this and (hopefully) send a patch upstream so this isn't needed for long, but no clue when I'll get a chance to do that.
