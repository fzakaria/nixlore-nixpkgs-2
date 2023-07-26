From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-runner docker executor broken since golang 1.20.6
Date: Wed, 26 Jul 2023 12:30:02 +0000
Message-ID: <245365.c1651712292@nixpkgs.nixlore.dev>
In-Reply-To: <245365@nixpkgs.nixlore.dev>
References: <245365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245365#issuecomment-1651712292
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I failed to revert that via an overlay. Ohh, well full blown fork+patch then.

It's really annoying that we ended up in a situation where you can't have gitlab _and_ GitHub runners deployed from the same revision, as GitHub runners are _too_ old to work with current GitHub, and gitlab-runners build against go which is busted 🤣
