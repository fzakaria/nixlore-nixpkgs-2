From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] runLaTeX: added dependency search path argument.
Date: Sun, 25 Apr 2021 14:11:41 +0000
Message-ID: <119883.c826331292@nixpkgs.nixlore.dev>
In-Reply-To: <119883@nixpkgs.nixlore.dev>
References: <119883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119883#issuecomment-826331292
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> _Turns out_, calling `toString` on a path actually converts to a string referring to the source file (not in `/nix/store`).

Well, you could always replace `toString` with string interpolation `${}`. I still could not understand why did you need toString in the first place and haven't had time to look into that.
