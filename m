From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoist: move to official electron app
Date: Thu, 18 Feb 2021 05:23:06 +0000
Message-ID: <113544.r592860266@nixpkgs.nixlore.dev>
In-Reply-To: <113544@nixpkgs.nixlore.dev>
References: <113544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113544#pullrequestreview-592860266
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

LGTM aside from those 2 small comments. Package builds and runs, ~~app icon seems to show up on GNOME~~, and I even get a little system tray icon.

EDIT: Oops, looks that app icon was from an already existing install of the `todoist-electron` package (strange how that works). Removing it and re-running this build, I no longer have an app icon.
