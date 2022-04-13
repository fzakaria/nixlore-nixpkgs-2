From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.niwidgets: init at 0.2.2
Date: Wed, 13 Apr 2022 14:16:53 +0000
Message-ID: <168423.c1098106715@nixpkgs.nixlore.dev>
In-Reply-To: <168423@nixpkgs.nixlore.dev>
References: <168423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168423#issuecomment-1098106715
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @bcdarwin, I've been working in python39, haven't checked against 310 yet, good to know there are some incompabilities there. Is failing under 310 a blocker to merge, or can we flag that this doesn't work on 310 yet?

> The `pythonImportsCheck` for `niwidgets` appears to be failing; maybe you need to `export HOME=$TMPDIR` or similar for that phase?

What error are you getting and is this with python3Packages, or a specific version? It's working for me but as I'm not on nixOS that doesn't mean much.


> Stylistically, a few more blank lines between logical sections of the expression would be slightly nicer.

What do you consider to be the logical sections? package level vars + src fetch, dependendencies, and meta maybe?
