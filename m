From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audacity: segmentation fault during startup
Date: Sun, 30 Aug 2020 15:43:01 +0000
Message-ID: <94865.c683435760@nixpkgs.nixlore.dev>
In-Reply-To: <94865@nixpkgs.nixlore.dev>
References: <94865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94865#issuecomment-683435760
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix for the cmake problem is now on master.

Cherry-picking the previous update attempt, in https://github.com/raboof/nixpkgs/pull/new/audacity-2.4.1-to-2.4.2-take2, indeed now reproduces a segfault for me.
