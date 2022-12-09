From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome language & locale settings are not applied
Date: Fri, 09 Dec 2022 23:31:24 +0000
Message-ID: <166913.c1344886822@nixpkgs.nixlore.dev>
In-Reply-To: <166913@nixpkgs.nixlore.dev>
References: <166913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166913#issuecomment-1344886822
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok did a bit of digging, and think I found what's causing the issue. It seems that due to #48517 (edit: and #70501), the environment variables declared in the NixOS configuration override any variables set by GNOME locally. #53448 and #48255 seem to be related.
