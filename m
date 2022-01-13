From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpvScripts.sponsorblock: unstable-2020-07-05 -> unstable-2021-12-23
Date: Thu, 13 Jan 2022 09:06:24 +0000
Message-ID: <154563.c1011934765@nixpkgs.nixlore.dev>
In-Reply-To: <154563@nixpkgs.nixlore.dev>
References: <154563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154563#issuecomment-1011934765
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the local database is broken, but adding `script-opts-append=sponsorblock-local_database=no` to the mpv.conf fixes that, see <https://github.com/po5/mpv_sponsorblock/issues/31>.
