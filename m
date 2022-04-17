From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [21.11] Can't Compose Email in Evolution (WebKitGtk issue)
Date: Sun, 17 Apr 2022 13:01:57 +0000
Message-ID: <168645.c1100871134@nixpkgs.nixlore.dev>
In-Reply-To: <168645@nixpkgs.nixlore.dev>
References: <168645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168645#issuecomment-1100871134
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that this happens on the release branch, I would propose to just disable compositing in webkitgtk by default. It seems that this was enabled by the webkitgtk update.
