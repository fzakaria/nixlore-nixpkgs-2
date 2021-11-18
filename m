From: "m-simonelli" <m-simonelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ricochet-refresh: init at 3.0.10
Date: Thu, 18 Nov 2021 06:42:56 +0000
Message-ID: <128440.c972582649@nixpkgs.nixlore.dev>
In-Reply-To: <128440@nixpkgs.nixlore.dev>
References: <128440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128440#issuecomment-972582649
X-GitHub-Login: m-simonelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, we're currently migrating to CMake, so these scripts will soon be out of date. See [this](https://github.com/blueprint-freespeech/ricochet-refresh/pull/118). I'll update with the PR for the new build system soon, but building should be as simple as `mkdir build && cd build && cmake -S ../src && cmake --build .` :)
