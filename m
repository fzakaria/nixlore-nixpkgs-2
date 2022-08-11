From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/klipper: add OOMScoreAdjust -999
Date: Thu, 11 Aug 2022 03:00:38 +0000
Message-ID: <185880.c1211505055@nixpkgs.nixlore.dev>
In-Reply-To: <185880@nixpkgs.nixlore.dev>
References: <185880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185880#issuecomment-1211505055
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On a related note though (here we go again), isn't preventing the OOM killer from doing a Will Smith only one part of it? Presumably we would also want to set both CPU and IO priorities to prevent starvation.

You're correct, ideally this service would use all possible things to mark it as "top priority, don't touch it under any conditions."
