From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: init at 3.88.4
Date: Fri, 08 Oct 2021 11:54:22 +0000
Message-ID: <139454.c938581752@nixpkgs.nixlore.dev>
In-Reply-To: <139454@nixpkgs.nixlore.dev>
References: <139454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139454#issuecomment-938581752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main issue is that their AppImage download link goes directly to the release version (no version is specified on the URL), which makes it troublesome if there is an update.

Just upload it to web.archive.org and use that link as the url.

> EDIT: Oh, it already got merged. Won't the derivation break once a new release is made?

As long as the hash got into the cache in time it will be pulled from that. Only if you invalidate the hash somehow it will refetch or if you have no cache.

> ... A darn shame. Were you able to make any progress building from source?

Building js/ts programs from source is a pain and adds a lot of lock files to the repo.
