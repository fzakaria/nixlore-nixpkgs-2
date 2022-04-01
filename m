From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prowlarr: add a module similar to sonarr/radarr/lidarr
Date: Fri, 01 Apr 2022 18:33:40 +0000
Message-ID: <166851.r929292522@nixpkgs.nixlore.dev>
In-Reply-To: <166851@nixpkgs.nixlore.dev>
References: <166851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166851#pullrequestreview-929292522
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We agreed when prowlarr was introduced that it doesn't have the same requirements as the other arr software wrt file permissions, becaues it is only access via its API, therefore `DynamicUser` was a concious decision and I'd like to hear a reason why it should be removed or I'll veto this change.

https://github.com/NixOS/nixpkgs/pull/136039#discussion_r722317458
