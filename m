From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing: match stale ids by subtracting in jq
Date: Thu, 05 Oct 2023 21:30:05 +0000
Message-ID: <259259.c1749673246@nixpkgs.nixlore.dev>
In-Reply-To: <259259@nixpkgs.nixlore.dev>
References: <259259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259259#issuecomment-1749673246
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, it seems like this approach is flawed. In the frontend the PUT endpoint is used, since that one is capable of escaping the IDs correctly. I guess we should do the same?
