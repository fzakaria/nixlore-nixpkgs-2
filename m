From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5.wrapQtAppsHook: move libs to depsTargetTargetPropagated
Date: Tue, 24 Oct 2023 23:56:46 +0000
Message-ID: <220518.c1778246393@nixpkgs.nixlore.dev>
In-Reply-To: <220518@nixpkgs.nixlore.dev>
References: <220518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220518#issuecomment-1778246393
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's splicing issues due to the use of `self` so I'm fixing those
