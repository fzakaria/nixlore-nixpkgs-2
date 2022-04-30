From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firrtl: init at 1.5.3
Date: Sat, 30 Apr 2022 23:09:43 +0000
Message-ID: <171065.c1114069447@nixpkgs.nixlore.dev>
In-Reply-To: <171065@nixpkgs.nixlore.dev>
References: <171065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171065#issuecomment-1114069447
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Derivation style is based on scalafix, scalafmt, metals derivations FWIW.

Since those use a tag containing the scala version, do the same here.
I think this helps with determinism, so maven containing the same release against newer scala doesn't break the deps derivation.
