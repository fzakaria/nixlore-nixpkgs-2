From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5.wrapQtAppsHook: move libs to depsTargetTargetPropagated
Date: Wed, 15 Mar 2023 23:00:50 +0000
Message-ID: <220518.c1470953750@nixpkgs.nixlore.dev>
In-Reply-To: <220518@nixpkgs.nixlore.dev>
References: <220518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220518#issuecomment-1470953750
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qtbase propagatedBuildInputs a lot of packages which now won't be in PATH and nor will their propagatedBuildInputs be

most build==host breakages caused by this will be packages using buildPythonPackage(because it has strictDeps)

there will most likely be more cross breakages
