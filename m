From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applyPatches: skip creating additional drv when no patches
Date: Thu, 22 Jun 2023 02:57:42 +0000
Message-ID: <236370.c1601947501@nixpkgs.nixlore.dev>
In-Reply-To: <236370@nixpkgs.nixlore.dev>
References: <236370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236370#issuecomment-1601947501
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I rebased off latest master, resolved conflicts, built mastodon and proxysql successfully (locally, ofborg seemed to never build them, sat queued forever), and compared them both with diffoscope vs. master builds and the only differences were store path hashes.
