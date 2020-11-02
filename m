From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] backintime-qt4: unbreak
Date: Mon, 02 Nov 2020 16:34:07 +0000
Message-ID: <102417.c720582398@nixpkgs.nixlore.dev>
In-Reply-To: <102417@nixpkgs.nixlore.dev>
References: <102417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102417#issuecomment-720582398
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might need to add an explicit `wrapQtAppsHook` to fix the missing Qt plugin problem
