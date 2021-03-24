From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonarr: 2.0.0.5344 -> 3.0.5.1144
Date: Wed, 24 Mar 2021 23:57:15 +0000
Message-ID: <115944.c806258564@nixpkgs.nixlore.dev>
In-Reply-To: <115944@nixpkgs.nixlore.dev>
References: <115944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115944#issuecomment-806258564
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I created an update script and I think it will be more reliable than getting the version from https://repology.org/metapackage/sonarr/versions. What do you think?

I guess one comment about grabbing the latest-versioned tag from github is that it might include pre-releases, which presumably we would not want. (I don't know how the bot works, or if it handles this.)
