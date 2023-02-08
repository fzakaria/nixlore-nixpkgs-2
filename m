From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] phpExtensions.opcache: fix test environment for darwin
Date: Wed, 08 Feb 2023 19:01:15 +0000
Message-ID: <215220.c1423097852@nixpkgs.nixlore.dev>
In-Reply-To: <215220@nixpkgs.nixlore.dev>
References: <215220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215220#issuecomment-1423097852
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep the blacklist.phpt test seems to be flaky on Darwin but it is a separate issue I think.
This test does not start a local server.
