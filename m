From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telegram-desktop: 4.8.4 -> 4.11.1
Date: Thu, 21 Sep 2023 13:52:59 +0000
Message-ID: <244598.c1729632671@nixpkgs.nixlore.dev>
In-Reply-To: <244598@nixpkgs.nixlore.dev>
References: <244598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244598#issuecomment-1729632671
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello random nixpkgs user, if you came here after your telegram-desktop started randomly crash, two notes for you:

1. The current version is 4.9.9, we're 16 releases late;
2. In-repo version now SIGABRT when receiving those new sponsored toasts `Data::SponsoredMessages` on channels.

I won't report (2) to upstream because of (1)...
