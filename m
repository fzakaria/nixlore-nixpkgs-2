From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: add package tests
Date: Tue, 13 Dec 2022 16:35:07 +0000
Message-ID: <205770.c1349009923@nixpkgs.nixlore.dev>
In-Reply-To: <205770@nixpkgs.nixlore.dev>
References: <205770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205770#issuecomment-1349009923
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle , thank you very much for review and your advice. I very much appreciate it. 

I am really not sure what's the best practice of using `mkDerivation finalAttrs`.

I saw lesson on this topic from @infinisil (https://youtu.be/x3EDiAKbnyI?t=463) and looked in to some existing package using it (https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/tippecanoe/default.nix) and both are using the same approach as my original PR. Nixpkgs docs is not helping too much.

May I kindly ask you to elaborate more why using `rev = finalAttrs.version;` is not a good idea ? I want to add package tests to multiple other packages, so I want to make sure I do it correctly.

Thank you very much.
