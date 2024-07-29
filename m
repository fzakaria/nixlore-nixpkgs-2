From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.importApply: init
Date: Mon, 29 Jul 2024 11:26:31 +0000
Message-ID: <230588.c2255679999@nixpkgs.nixlore.dev>
In-Reply-To: <230588@nixpkgs.nixlore.dev>
References: <230588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230588#issuecomment-2255679999
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi there 👋

maybe it's quite obvious to anyone but me... apologies if so... but could someone please explain to me what was so bad with the channels **syntax**? specifically the ability to reference a channel (analogous to a flake input) via `import <nixpkgs>` when `nixpkgs` was set in `NIX_PATH` environment variable.

let's forget implementation for a moment and pretend in a flakes world it is technically easy to implement functionally such that all my inputs are available via the old channel syntax (ie. `<flake_input_1>`, `<flake_input_2>`, etc...)  and still hermetic - why is this syntax bad/undesirable?

from my point of view it seems no worse than what is presented here and has the advantage that it is familiar syntax - but i assume i am missing something rather obvious on why what i am asking isn't good... any help?

thanks!
