From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Wed, 15 Feb 2023 16:40:47 +0000
Message-ID: <212930.c1431660171@nixpkgs.nixlore.dev>
In-Reply-To: <212930@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#issuecomment-1431660171
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MatthewCroughan Unfortunately, transmission isn't a very capable client IIRC. You want to use something that uses the latest version of https://github.com/arvidn/libtorrent. qbittorrent is one of those, albeit it's a bit bloated.
