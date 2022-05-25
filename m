From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtime: Failed to start GeoClue2 Client
Date: Wed, 25 May 2022 08:34:52 +0000
Message-ID: <130555.c1136956686@nixpkgs.nixlore.dev>
In-Reply-To: <130555@nixpkgs.nixlore.dev>
References: <130555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130555#issuecomment-1136956686
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess there are still multiple problems:

1) geoclue fails if you are on a non gnome environment
2) even if you disable the feature which is causes the avahi update the timezone is not adjusted

I guess you are right when we track these separately.

Note: I'm recently switched to tzupdate and configured it to run on every network connection which works quite well.
