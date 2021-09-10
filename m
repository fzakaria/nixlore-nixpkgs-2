From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: fix steamwebhelper
Date: Fri, 10 Sep 2021 21:16:58 +0000
Message-ID: <137307.c917217236@nixpkgs.nixlore.dev>
In-Reply-To: <137307@nixpkgs.nixlore.dev>
References: <137307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137307#issuecomment-917217236
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This works when launched from a shell, but not from the XDG Desktop Entry. Any ideas why?

unless you rebuild your system and reboot, it might be pointing at a different store path
