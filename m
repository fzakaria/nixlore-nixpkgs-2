From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: Fix tests on darwin
Date: Tue, 04 Jan 2022 10:27:27 +0000
Message-ID: <152728.c1004691132@nixpkgs.nixlore.dev>
In-Reply-To: <152728@nixpkgs.nixlore.dev>
References: <152728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152728#issuecomment-1004691132
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Out of academic curiosity I tried reproducing the rpath error on EC2 mac instances. 10.15.7 & 11.6.1 build fine, 12.0.1 fails. Looks like it's a new problem in Monterey.)
