From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Systemd stage 1 assert initrd commands are empty
Date: Thu, 03 Aug 2023 14:10:30 +0000
Message-ID: <227633.c1664057557@nixpkgs.nixlore.dev>
In-Reply-To: <227633@nixpkgs.nixlore.dev>
References: <227633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227633#issuecomment-1664057557
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In principle, it should be. A cursory look suggests that all the uses are already conditional on classic initrd.
