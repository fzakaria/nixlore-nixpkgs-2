From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable oomd
Date: Fri, 22 Apr 2022 11:09:03 +0000
Message-ID: <169613.c1106407288@nixpkgs.nixlore.dev>
In-Reply-To: <169613@nixpkgs.nixlore.dev>
References: <169613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169613#issuecomment-1106407288
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can the release notes more prominently describe that this doesn't do anything by default, and refer to the enable*Slice options?

I could also envision desktop environments that spin up new cgroups, like GNOME, to enable these slice options. Similar to what Fedora intends to do, depending on the installed DE.
