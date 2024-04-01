From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add "check cherry-picks" github action
Date: Mon, 01 Apr 2024 13:53:36 +0000
Message-ID: <172098.c2029795200@nixpkgs.nixlore.dev>
In-Reply-To: <172098@nixpkgs.nixlore.dev>
References: <172098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172098#issuecomment-2029795200
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to fix an iteration bug (subshells :roll_eyes:) and use checkout v4 with `filter` argument allowing me to do `blob:none` and make it a *lot* faster.
