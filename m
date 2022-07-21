From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: add a notice to the citation notice
Date: Thu, 21 Jul 2022 08:55:54 +0000
Message-ID: <182188.c1191225699@nixpkgs.nixlore.dev>
In-Reply-To: <182188@nixpkgs.nixlore.dev>
References: <182188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182188#issuecomment-1191225699
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, fine, let's satisfy the author's wishes then by instead adding a warning that mentions parallel's nature before the user gets committed to using it instead of only mentioning `man parallel_alternatives` once you are in the rabbit hole (:

> In other words: It is preferable having fewer users, who all know they
> should cite, over having many users, who do not know they should cite.

```
ckie@cookiemonster ~/git/nixpkgs -> ./result/bin/parallel
Academic tradition requires you to cite works you base your article on.
If you use programs that use GNU Parallel to process data for an article in a
scientific publication, please cite:
 
  Tange, O. (2022, March 22). GNU Parallel 20220322 ('Маріуполь').
  Zenodo. https://doi.org/10.5281/zenodo.6377950
 
This helps funding further development; AND IT WON'T COST YOU A CENT.
If you pay 10000 EUR you should feel free to use GNU Parallel without citing.
 
More about funding GNU Parallel and the citation notice:
https://www.gnu.org/software/parallel/parallel_design.html#Citation-notice
 
To silence this citation notice: run 'parallel --citation' once.
 
[nixpkgs] The above notice is NOT legally binding.
[nixpkgs]
[nixpkgs] If you would not like to manually agree to citing parallel you may
[nixpkgs] find an alternative in 'man parallel_alternatives' or use parallel
[nixpkgs] with 'parallel-full.override { willCite = true; }' instead.
 
Come on: You have run parallel 32 times. Isn't it about time
you run 'parallel --citation' once to silence the citation notice?
 
parallel: Warning: Input is read from the terminal. You are either an expert
parallel: Warning: (in which case: YOU ARE AWESOME!) or maybe you forgot
parallel: Warning: ::: or :::: or -a or to pipe data into parallel. If so
parallel: Warning: consider going through the tutorial: man parallel_tutorial
parallel: Warning: Press CTRL-D to exit.
```
