From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfetch: init at unstable-2022-03-24
Date: Mon, 21 Mar 2022 20:31:02 +0000
Message-ID: <164132.c1074389700@nixpkgs.nixlore.dev>
In-Reply-To: <164132@nixpkgs.nixlore.dev>
References: <164132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164132#issuecomment-1074389700
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good chance that it's one of the pre/post scripts that's breaking it. Try to remove them one by one and see if that fixes the `setup` error, then figure out where the syntax error is at.

In general, complaints about `setup` are shown since the scripts are sourced/included in the setup script during the build, which makes it kinda confusing.
