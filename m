From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reanimate-svg: disable tests & unmark broken
Date: Wed, 22 Jun 2022 21:24:28 +0000
Message-ID: <178511.c1163613786@nixpkgs.nixlore.dev>
In-Reply-To: <178511@nixpkgs.nixlore.dev>
References: <178511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178511#issuecomment-1163613786
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think disabling the tests is OK.

The reason I say this is because one of the tests is about Arabic lettering and requires a font by the Center for Research in Urdu Language Processing. And I don’t know how you’d go about including that.
