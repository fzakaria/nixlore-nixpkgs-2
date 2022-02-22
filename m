From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: Move dune, ocaml and findlib to nativeBuildInputs
Date: Tue, 22 Feb 2022 09:19:56 +0000
Message-ID: <161111.c1047585334@nixpkgs.nixlore.dev>
In-Reply-To: <161111@nixpkgs.nixlore.dev>
References: <161111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161111#issuecomment-1047585334
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't all the ocamlBuildInputs be included in nativeBuildInputs then (instead of some being duplicated)?

I changed it so some of the `ocamlBuildInputs` are now in a new `ocamlNativeBuildInputs` so that they are split correctly, I missed this part in the first commit.

> Why the menhir dependency? AFAICT, Coq does not depend on menhir and never has.

I thought I saw menhir somewhere, it is now removed, thanks for pointing it out

Could you have another look @Zimmi48? Thanks!
