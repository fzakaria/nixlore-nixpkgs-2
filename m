From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] KDE Frameworks 5.80 and Applications 20.12.3
Date: Mon, 05 Apr 2021 13:52:25 +0000
Message-ID: <117947.c813404119@nixpkgs.nixlore.dev>
In-Reply-To: <117947@nixpkgs.nixlore.dev>
References: <117947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117947#issuecomment-813404119
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   I implemented this, and it doesn't seem to have broken anything as all
>   applications were already using the latest Qt version.

FWIW, I had a look earlier and I would done it the same way that you did it. Can't we drop qtbase as well and simply propagate that the same way?
