From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxd: enable support for experimental LXD UI
Date: Mon, 03 Jul 2023 20:28:34 +0000
Message-ID: <241314.c1619118934@nixpkgs.nixlore.dev>
In-Reply-To: <241314@nixpkgs.nixlore.dev>
References: <241314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241314#issuecomment-1619118934
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the UI need to be packaged inside the lxd package, or can it be a standalone package instead? I haven’t tested it but if it isn’t required to be tightly coupled I would prefer to separate it. (Or move into the wrapper I’m proposing in #240639)
