From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: improve reproducibility
Date: Tue, 19 Apr 2022 18:32:12 +0000
Message-ID: <169080.c1102960990@nixpkgs.nixlore.dev>
In-Reply-To: <169080@nixpkgs.nixlore.dev>
References: <169080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169080#issuecomment-1102960990
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A tests.texlive

...

       >   /nix/store/v3q9bjd9ajdw3s858zipg0bynaj2diwl-texlive-combined-full-2021-final/share/texmf-var/fonts/map/pdftex/updmap:
       >      4410454 2022-04-19 18:30:49 pdftex_dl14.map
       >      4408789 2022-04-19 18:30:48 pdftex_ndl14.map
       >           15 2022-04-19 18:30:49 pdftex.map -> pdftex_dl14.map
       >   /nix/store/v3q9bjd9ajdw3s858zipg0bynaj2diwl-texlive-combined-full-2021-final/share/texmf-var/fonts/map/dvipdfmx/updmap:
       >        12042 2022-04-19 18:30:47 kanjix.map
       >
       > Transcript written on "/nix/store/v3q9bjd9ajdw3s858zipg0bynaj2diwl-texlive-combined-full-2021-final/share/texmf-var/web2c/updmap.log".
       > updmap: Updating ls-R files.
       > sort: cannot read: /nix/store/v3q9bjd9ajdw3s858zipg0bynaj2diwl-texlive-combined-full-2021-final/share/texmf-config/web2c/updmap.cfg: No such file or directory
```
