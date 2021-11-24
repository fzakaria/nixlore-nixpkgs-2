From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ricochet-refresh: init at 3.0.10
Date: Wed, 24 Nov 2021 23:18:33 +0000
Message-ID: <128440.c978436859@nixpkgs.nixlore.dev>
In-Reply-To: <128440@nixpkgs.nixlore.dev>
References: <128440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128440#issuecomment-978436859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, we're currently migrating to CMake, so these scripts will soon be out of date. See [this](https://github.com/blueprint-freespeech/ricochet-refresh/pull/118). I'll update with the PR for the new build system soon, but building should be as simple as `mkdir build && cd build && cmake -S ../src && cmake --build .` :)

cmake should do everything via its wrapper in NixOS.
