From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: reduce closure size
Date: Thu, 02 Jun 2022 19:46:52 +0000
Message-ID: <170460.c1145276887@nixpkgs.nixlore.dev>
In-Reply-To: <170460@nixpkgs.nixlore.dev>
References: <170460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170460#issuecomment-1145276887
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm all for @06kellyjac 's suggestion to just use a wrapper script. The current situation is still bad if a specific samba version has been set via `samba.package`.
