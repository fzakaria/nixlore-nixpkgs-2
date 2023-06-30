From: "mayjs" <mayjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: 2.10.4 -> 2.10.18
Date: Fri, 30 Jun 2023 07:23:58 +0000
Message-ID: <223134.c1614242304@nixpkgs.nixlore.dev>
In-Reply-To: <223134@nixpkgs.nixlore.dev>
References: <223134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223134#issuecomment-1614242304
X-GitHub-Login: mayjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello @mayjs, is it possible to update to 2.11.11 since the encryption method is updated and newer and older version are no longer compatible. Notes created in a newer version cannot be decrypted in the older version.

Yes, updating should be easy, usually a version bump and update of the checksums in the package is enough. Judging by this PR it might take a while for the update to get merged though, so you might need to use an overlay in the meantime.
