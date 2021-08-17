From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: fix failing patch downloads.
Date: Tue, 17 Aug 2021 19:31:15 +0000
Message-ID: <134354.r732147462@nixpkgs.nixlore.dev>
In-Reply-To: <134354@nixpkgs.nixlore.dev>
References: <134354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134354#pullrequestreview-732147462
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The first patch works fine (same hash) with
```
      url = "https://files.gnupg.net/file/data/w43xz2zf73pnyqk5mm5l/PHID-FILE-hm2x5mjntsdyxrxve5tb/file";
```
(referenced by their git UI https://dev.gnupg.net which seems to work)

Even without a working URL we could avoid rebuilds, but simply replacing the URLs should be better anyway.
