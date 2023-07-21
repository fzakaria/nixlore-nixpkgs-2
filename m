From: "akho" <akho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcl: fix #243831
Date: Fri, 21 Jul 2023 06:10:31 +0000
Message-ID: <243838.c1645032536@nixpkgs.nixlore.dev>
In-Reply-To: <243838@nixpkgs.nixlore.dev>
References: <243838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243838#issuecomment-1645032536
X-GitHub-Login: akho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed the test to run in `passthru.tests`, instead of `installCheck`, as recommended in the Nixpkgs manual.
