From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: 1.38.4 -> 1.40.0
Date: Sat, 10 Sep 2022 23:10:40 +0000
Message-ID: <187181.c1242817847@nixpkgs.nixlore.dev>
In-Reply-To: <187181@nixpkgs.nixlore.dev>
References: <187181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187181#issuecomment-1242817847
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for pointing that out, it looks like NM switched to gettext at least a year ago. This means we need to add perl to build inputs for introspection, as it no longer is happily included through intltool.

(sorry for leaving this for so long, it seems like some time off coincided with 1.40.0 coming out)
