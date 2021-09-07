From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Tue, 07 Sep 2021 13:17:21 +0000
Message-ID: <130380.c914298590@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-914298590
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what is the status of that?

The desktop runs, but with [issues from upstream (i.e. from elementary) and probably downstream (i.e. from me)](https://github.com/NixOS/nixpkgs/pull/130380#issue-691591987). The upstream [6.0.x / 6.1 board](https://github.com/orgs/elementary/projects/90) ~~has no updates for 5 days~~ and ~~no new releases are made in September yet~~. Based on past experience (Pantheon 5.1.x), they will probably have point release every months. If this should not be merged in a short period, we can continue track 6.0.2 updates and merge this in October. If we do not track 6.0.2 here, I am not sure if there is anything I can do. I think the upcoming GNOME 41 update will not affect us (as we don't use the latest mutter and gnome-settings-daemon) but definitely we want to merge this before 21.11 branch off.

---

For anyone that is interested in the locking issue, related info:

- https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-885990998 (the issue)
- https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-886868145 (logs)
- https://github.com/elementary/gala/issues/1214 (upstream report)

@jtojnar Any ideas?
