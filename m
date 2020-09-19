From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compile julia wrong with the output info "No rule to make target '/nix/store/mr8q9cdzmpgc8q8jy2s2fgk50kxmkqjv-pcre2-10.34/include/pcre2.h', needed by 'pcre_h.jl'. Stop "
Date: Sat, 19 Sep 2020 18:50:08 +0000
Message-ID: <97886.c695343791@nixpkgs.nixlore.dev>
In-Reply-To: <97886@nixpkgs.nixlore.dev>
References: <97886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97886#issuecomment-695343791
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prehonor the state of Julia in Nixpkgs is tracked at https://github.com/NixOS/nixpkgs/issues/91930 . A draft PR to fix it is at #98043 . A PR to remove / disable broken / old julia derivations is at #93333 . I'm closing this in favor of the other issues.

Regards.
