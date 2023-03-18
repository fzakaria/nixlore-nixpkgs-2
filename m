From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Qtile
Date: Sat, 18 Mar 2023 17:35:12 +0000
Message-ID: <221761.c1474923458@nixpkgs.nixlore.dev>
In-Reply-To: <221761@nixpkgs.nixlore.dev>
References: <221761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221761#issuecomment-1474923458
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah ok, so `pywlroots` requires 0.16, but `wlroots` defaults to 0.15, hence the requirement for the pin. Got it.
