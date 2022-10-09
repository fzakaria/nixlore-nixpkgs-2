From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prowlarr: add user/group & dataDir options
Date: Sun, 09 Oct 2022 20:38:16 +0000
Message-ID: <172246.r1135385283@nixpkgs.nixlore.dev>
In-Reply-To: <172246@nixpkgs.nixlore.dev>
References: <172246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172246#pullrequestreview-1135385283
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please use a bind mount instead of trying to remove `DynamicUser`. Please read up on the initial PR where this was discussed. https://github.com/NixOS/nixpkgs/pull/136039#discussion_r722317458
