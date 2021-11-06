From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana: 8.1.6 -> 8.2.3, fix CVE-2021-41174, enable `buildGo117Module`
Date: Sat, 06 Nov 2021 19:53:18 +0000
Message-ID: <144588.c962501754@nixpkgs.nixlore.dev>
In-Reply-To: <144588@nixpkgs.nixlore.dev>
References: <144588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144588#issuecomment-962501754
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, go_1_17 has been unmarked broken on x86_64-darwin so you can do away with the darwin disablement in pkgs/development/go-modules/generic/default.nix and grafana.meta.
