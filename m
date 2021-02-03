From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libkeyfinder: 2.1 -> 2.2.4
Date: Wed, 03 Feb 2021 04:35:00 +0000
Message-ID: <111633.c772219644@nixpkgs.nixlore.dev>
In-Reply-To: <111633@nixpkgs.nixlore.dev>
References: <111633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111633#issuecomment-772219644
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know how to fix it? I e.g. tried messing around with `CMAKE_LINK_LIBRARY_FLAG` but to no avail.

Ah, I didn't dig deeper than that, but given that upstream runs the `install` step before running tests, we *probably* (note: just guessing) may want to use `installCheckPhase` instead.
