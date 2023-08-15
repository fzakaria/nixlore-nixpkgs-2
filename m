From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rxvt-unicode: 9.30 -> 9.31
Date: Tue, 15 Aug 2023 18:32:38 +0000
Message-ID: <236673.c1679410433@nixpkgs.nixlore.dev>
In-Reply-To: <236673@nixpkgs.nixlore.dev>
References: <236673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236673#issuecomment-1679410433
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing some regressions likely since this bump. Most importantly unicode symbols are no longer working for me which also makes my prompt broken. Also in xmonad my initial prompt is is located in bad place because it badly reacts to xmonad resizing the window immediately after it's been open.

Am I the only one experiencing these weird regressions?
