From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Packaging request] Bluemail
Date: Fri, 30 Dec 2022 17:57:55 +0000
Message-ID: <154270.c1368033101@nixpkgs.nixlore.dev>
In-Reply-To: <154270@nixpkgs.nixlore.dev>
References: <154270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154270#issuecomment-1368033101
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pmarreck I checked the upstream Bluemail deb file and it seems the version is still the same, at least of the deb-archive. So looks like there is no newer version which might fix some issues.

We mirrored the upstream deb-file to archive.org because upstream always offers the same download link regardless of the actual version. This is bad for us since it could break the package any time in this case
