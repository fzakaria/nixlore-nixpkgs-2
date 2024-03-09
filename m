From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.xontrib-*: init at various
Date: Sat, 09 Mar 2024 18:54:43 +0000
Message-ID: <241386.c1986948354@nixpkgs.nixlore.dev>
In-Reply-To: <241386@nixpkgs.nixlore.dev>
References: <241386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241386#issuecomment-1986948354
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Elocubrations:

I fell that this approach for creating a new "scope block" is becoming inconsistent.
Call me pedantic, but since, roughly speaking, xontribs are to xonsh what modules are for a kernel, I believe xontribs should be treated as standalone packages.

Further, that coordination between xonsh and xontribs should happen via NixOS or Home Manager module system.
