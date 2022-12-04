From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Switch default openFirewall to false for NixOS services
Date: Sun, 04 Dec 2022 16:25:47 +0000
Message-ID: <204472.r1203677855@nixpkgs.nixlore.dev>
In-Reply-To: <204472@nixpkgs.nixlore.dev>
References: <204472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204472#pullrequestreview-1203677855
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

None of these services should render the server running these unreachable, so reverting or fixing should be relatively trivial for an administrator. `stateVersion` is usually used if a change will impact user-data if not deployed correctly (e.g. changes to the postgresql module). Adding an entry to the release-notes should thus be sufficient IMHO (but I wouldn't want to merge it without one).

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
