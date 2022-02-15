From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi browser segfaults when experimental wayland support is enabled
Date: Tue, 15 Feb 2022 20:57:01 +0000
Message-ID: <144860.c1040784900@nixpkgs.nixlore.dev>
In-Reply-To: <144860@nixpkgs.nixlore.dev>
References: <144860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144860#issuecomment-1040784900
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a distinct issue from #126652, so suggest reopening.
I took a crack at adding the wayland client libs to the package which got rid of the error but not the fatal, so I think this isn't ready yet upstream.
