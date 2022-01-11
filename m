From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-software: 41.2 -> 41.3
Date: Tue, 11 Jan 2022 09:35:42 +0000
Message-ID: <154413.r848903592@nixpkgs.nixlore.dev>
In-Reply-To: <154413@nixpkgs.nixlore.dev>
References: <154413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154413#pullrequestreview-848903592
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://gitlab.gnome.org/GNOME/gnome-software/-/compare/41.2...41.3

Change:
gs-age-rating-context-dialog: Fix coalescing groups when rating is lower

> When the age rating of one group is lower than the group it’s to be
coalesced into, it should still be coalesced. Previously, coalescing
would only happen if the ages were identical.

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
