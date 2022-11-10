From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/sources: remove 2 usages of toString on a path which will be read using fileContents
Date: Thu, 10 Nov 2022 01:51:19 +0000
Message-ID: <199812.c1309658263@nixpkgs.nixlore.dev>
In-Reply-To: <199812@nixpkgs.nixlore.dev>
References: <199812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199812#issuecomment-1309658263
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this PR supposed to solve the fact that `nixos-rebuild` takes a lot of RAM (~1.3G) when the input is a flake (not tried without flake) as it tries to evaluate the whole nixpkgs repository? Or is it unrelated?
