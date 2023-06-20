From: "cultpony" <cultpony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [restic] Allow backup without prune/check
Date: Tue, 20 Jun 2023 06:24:30 +0000
Message-ID: <216457.c1598184154@nixpkgs.nixlore.dev>
In-Reply-To: <216457@nixpkgs.nixlore.dev>
References: <216457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216457#issuecomment-1598184154
X-GitHub-Login: cultpony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes but then forget isn't run at all either, I would like to run forget without the check or prune, as I can prune the repo later without issue but atm it's causing issues with the repo randomly just being deadlocked due to an OOM event.
