From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: updates
Date: Tue, 05 Jan 2021 12:27:55 +0000
Message-ID: <108389.c754605616@nixpkgs.nixlore.dev>
In-Reply-To: <108389@nixpkgs.nixlore.dev>
References: <108389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108389#issuecomment-754605616
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> idea-ultimate (with dwm as window manager) exits with following error, after some interactions

Interesting, I've been using idea-community from this PR (with notion as window manager) for a while and didn't have problems so far - you'd expect them to be pretty similar in how they interact with xcb.

Perhaps we should roll back the ultimate upgrade until someone has time to look into this properly?
