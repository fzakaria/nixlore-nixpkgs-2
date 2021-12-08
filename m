From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ksysguard throw message is not helpful
Date: Wed, 08 Dec 2021 00:10:52 +0000
Message-ID: <148452.c988363081@nixpkgs.nixlore.dev>
In-Reply-To: <148452@nixpkgs.nixlore.dev>
References: <148452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148452#issuecomment-988363081
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, this is more confusing than I thought at first because i don't disable `allowAliases` anywhere and yet it still throws.

The throw isn't supposed to happen with allowAliases = false, it's
supposed to (and does, AFAIK) happen with allowAliases = true.  It's a
bit confusing, but is how removal messages in Nixpkgs work.  If you have
aliases enabled, you get an error message, otherwise the attribute just
doesn't exist.
