From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: propagate libiconv on darwin
Date: Mon, 19 Sep 2022 10:59:59 +0000
Message-ID: <190093.c1250869313@nixpkgs.nixlore.dev>
In-Reply-To: <190093@nixpkgs.nixlore.dev>
References: <190093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190093#issuecomment-1250869313
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> shouldn't be too many 

Quick grep looks like 100 or so?

> Might be better to just do it in this PR? Do you suggest not doing so only because we can get feedback from OfBorg, or...?

Not doing it as part of this PR would mean we avoid any conflicts while it going though staging/staging-next.
