From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] KiCad: 5.1.12 -> 6.0.0; and a bunch of cleanup
Date: Sat, 25 Dec 2021 23:08:18 +0000
Message-ID: <152149.c1001081940@nixpkgs.nixlore.dev>
In-Reply-To: <152149@nixpkgs.nixlore.dev>
References: <152149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152149#issuecomment-1001081940
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't we just use `wxGTK = wxGTK31-gtk3` and `wxPython = wxPython_4_1` with no `if (stable) ... else ...` ?

"just", there's at least 9 attributes providing `wxWidgets`...
and i've had compatibility issues with mixing them with versions of `wxPython`

i'm going to look into if the reasons for the specific versions still apply
(i think it at least used to be the wx combo for unstable didn't support the python terminal but brought high DPI)

\</rant>

thanks for pointing that out, i forgot the reason for it may not apply anymore
