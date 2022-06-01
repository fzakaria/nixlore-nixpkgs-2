From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] execline: 2.8.2.0 -> 2.8.3.0
Date: Wed, 01 Jun 2022 08:30:26 +0000
Message-ID: <168341.c1143283742@nixpkgs.nixlore.dev>
In-Reply-To: <168341@nixpkgs.nixlore.dev>
References: <168341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168341#issuecomment-1143283742
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The separately maintained man pages are already in nixpkgs as `execline-man-pages`. Adding them to the main package is inappropriate because they are maintained separately, so not always a correspoinding man pages release is available when execline is updated.
