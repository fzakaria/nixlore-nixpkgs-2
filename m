From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: 0.9.70 -> 0.9.72
Date: Thu, 26 Jan 2023 00:54:11 +0000
Message-ID: <211245.c1404423307@nixpkgs.nixlore.dev>
In-Reply-To: <211245@nixpkgs.nixlore.dev>
References: <211245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211245#issuecomment-1404423307
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still investigating cause, but this seems to have broken my firejail of firefox somehow.  Firejail emits a bunch of various warnings (most of which have been there forever, one of which might be new, or at least I don't recognise - something about stacking profiles) and then at the end gets a "no such file or directory" trying to start the child.

I rolled back for now and will look into it more later as well as read firejail changelogs (maybe I have to adapt something in my config?), just noting here in case others find something similar.
