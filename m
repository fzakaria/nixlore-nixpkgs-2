From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: init taggedSubmodule
Date: Wed, 06 Mar 2024 22:52:15 +0000
Message-ID: <254790.c1981992023@nixpkgs.nixlore.dev>
In-Reply-To: <254790@nixpkgs.nixlore.dev>
References: <254790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254790#issuecomment-1981992023
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My main reasoning for wanting this is that i try to use completely freeform options if possible, without any hardcoded or special cased options. If that is not possible, then i want to keep the option as similar to the upstream config file as possible and most upstreams use the `taggedSubmodule` style.
