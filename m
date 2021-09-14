From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow environment variable for /etc/ files (i.e. /etc/protocols)
Date: Tue, 14 Sep 2021 04:38:47 +0000
Message-ID: <137601.c918795017@nixpkgs.nixlore.dev>
In-Reply-To: <137601@nixpkgs.nixlore.dev>
References: <137601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137601#issuecomment-918795017
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the feedback -- I changed to a 'work in progress' status while I continue to noodle on this.

Anyone with more familiarity in glibc: I'm trying to find the _read_ call for the protocols file so I can do a fallback check there when the file is missing.
