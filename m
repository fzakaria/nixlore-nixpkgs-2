From: "Netruk44" <Netruk44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.47.0 -> 0.48.0
Date: Mon, 31 Jul 2023 00:20:01 +0000
Message-ID: <245433.c1657307765@nixpkgs.nixlore.dev>
In-Reply-To: <245433@nixpkgs.nixlore.dev>
References: <245433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245433#issuecomment-1657307765
X-GitHub-Login: Netruk44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's some additional changes to make Darwin build this new version. Luckily, it turns out I already had a branch in my local nixpkgs with the required changes: https://github.com/Netruk44/nixpkgs/commit/2a0e29493b3fd5eca0479ba740750ee4d4de15d7

You can likely ignore the mygui override I made in this commit, but 0.48 requires `CoreMedia` and `VideoToolbox` to be added to the build.
