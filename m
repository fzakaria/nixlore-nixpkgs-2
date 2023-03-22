From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add LTS version of GnuPG and update libgcrypt to latest LTS version
Date: Wed, 22 Mar 2023 10:43:37 +0000
Message-ID: <215109.c1479316840@nixpkgs.nixlore.dev>
In-Reply-To: <215109@nixpkgs.nixlore.dev>
References: <215109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215109#issuecomment-1479316840
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally got around to inspect the patches, @trofi.

Obsoleted patches have been removed, other patches have been updated to apply cleanly.

I'm happy to remove the `0001-dirmngr-Only-use-SKS-pool-CA-for-SKS-pool.patch` altogether, if folks prefer to not have it lie around unused.
The thing with this patch is that the code it patches is commented out upstream with the note that it has been _"[d]isabled […] to due problems with the standard hkps pool."_
