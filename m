From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-calendar: 41.0 -> 41.1
Date: Sun, 14 Nov 2021 02:19:55 +0000
Message-ID: <145839.r805419270@nixpkgs.nixlore.dev>
In-Reply-To: <145839@nixpkgs.nixlore.dev>
References: <145839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145839#pullrequestreview-805419270
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ nix run github:jtojnar/what-changed between-commits fa591a4b166b6b56befdcf8f3f942a703dfce2b8
fa591a4b166b6b56befdcf8f3f942a703dfce2b8: gnome.gnome-calendar: 41.0 -> 41.1
	(https://ftp.gnome.org/pub/GNOME/sources/gnome-calendar/41/gnome-calendar-41.1.news)
	Major changes in 41.1:
	* Fix Google Meet URL detection
	* Updated translations
```

- [41.0...41.1 diff](https://gitlab.gnome.org/GNOME/gnome-calendar/-/compare/41.0...41.1)
- [utils: Fix Google Meet URL template](https://gitlab.gnome.org/GNOME/gnome-calendar/-/merge_requests/187) - fixes [#749](https://gitlab.gnome.org/GNOME/gnome-calendar/-/issues/749)

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
