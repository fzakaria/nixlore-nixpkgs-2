From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/localtimed: hopefully fix geoclue
Date: Sat, 04 Jun 2022 11:18:58 +0000
Message-ID: <175831.c1146590790@nixpkgs.nixlore.dev>
In-Reply-To: <175831@nixpkgs.nixlore.dev>
References: <175831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175831#issuecomment-1146590790
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module rename shouldn't have been done without adding a `mkRenamedOptionModule`, as things stand this creates a lot of unnecessary breakage for users that requires them to dig through the options list just to find out that they need to add one measly ‘d’.
