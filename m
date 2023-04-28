From: "nxg" <nxg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lilypond build may need FONTCONFIG configuration
Date: Fri, 28 Apr 2023 14:37:44 +0000
Message-ID: <209525.c1527667923@nixpkgs.nixlore.dev>
In-Reply-To: <209525@nixpkgs.nixlore.dev>
References: <209525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209525#issuecomment-1527667923
X-GitHub-Login: nxg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be happy to try to help test, but I'd need some handholding, as I've never fully got to grips with the Nix language.

I presume all that's required is to confirm that the suggested `FONTCONFIG_FILE` setting has the right effect on Darwin, but in which file?  I don't see a `.nix` in `/nix/store/4kkk1v4ijx3gp54d8pxgim6xmkh6ppcg-lilypond-2.22.2` on my machine (but I know enough to not expect that to be there).

If you can point me towards the right `.nix` file on <https://github.com/NixOS/nixpkgs/tree> (?), I can try making the edit and doing `...$CMD...` here to verify it works.
