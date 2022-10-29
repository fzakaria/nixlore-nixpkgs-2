From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container: Run containers using unified cgroup hierarchy
Date: Sat, 29 Oct 2022 20:25:01 +0000
Message-ID: <196413.c1295963418@nixpkgs.nixlore.dev>
In-Reply-To: <196413@nixpkgs.nixlore.dev>
References: <196413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196413#issuecomment-1295963418
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That worked! I can see with `systemctl status` that the container is no longer tainted. Working on a PR now
