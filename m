From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 13.8.5 -> 13.9.4
Date: Sat, 20 Mar 2021 09:27:49 +0000
Message-ID: <116798.c803278564@nixpkgs.nixlore.dev>
In-Reply-To: <116798@nixpkgs.nixlore.dev>
References: <116798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116798#issuecomment-803278564
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's actually hold off on this for a bit. I'm seeing very strange incidents where `puma` terminates once every twelve hours. I'll need to sort out what is going on here.

That's expected behaviour:

> By default, the Puma Worker Killer will restart a worker if it exceeds a memory limit. Additionally, rolling restarts of Puma workers are performed every 12 hours.

\- https://docs.gitlab.com/omnibus/settings/puma.html#puma-worker-killer
