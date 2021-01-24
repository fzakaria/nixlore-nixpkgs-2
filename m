From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] cmake: fix build on darwin
Date: Sun, 24 Jan 2021 06:36:49 +0000
Message-ID: <110647.c766300643@nixpkgs.nixlore.dev>
In-Reply-To: <110647@nixpkgs.nixlore.dev>
References: <110647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110647#issuecomment-766300643
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fwiw, I was able to build cmake-boot, and proceed until findutils failed due to https://github.com/NixOS/nixpkgs/pull/109058. After reverting that commit, I am able to build darwin stdenv.
