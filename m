From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: 1.1.2 -> 1.2
Date: Sun, 15 May 2022 18:36:07 +0000
Message-ID: <173184.c1126993353@nixpkgs.nixlore.dev>
In-Reply-To: <173184@nixpkgs.nixlore.dev>
References: <173184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173184#issuecomment-1126993353
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The clipart importer has been re-added, though now it seems to use `requests` so we should not need to re-add glib-networking:

https://gitlab.com/inkscape/extras/inkscape-import-clipart/-/blob/ad94a095f76653b0dcfaff3eca4a6e72b8a6028e/import_sources.py#L229

Should be tested either way.
