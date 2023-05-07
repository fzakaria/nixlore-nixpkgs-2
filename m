From: "JaxonWright" <JaxonWright@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam beta client can't find gsettings schemas
Date: Sun, 07 May 2023 01:02:27 +0000
Message-ID: <230246.c1537258075@nixpkgs.nixlore.dev>
In-Reply-To: <230246@nixpkgs.nixlore.dev>
References: <230246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230246#issuecomment-1537258075
X-GitHub-Login: JaxonWright
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Exporting GSETTINGS_SCHEMA_DIR manually did not work for me.
> 
> I left beta participation by removing the file: ~/.local/share/Steam/package/beta

For me, this was in the location `~/snap/steam/common/.steam/steam/package/beta`. Removing that file worked.
