From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: make gzipped docker images faster to update by rsync
Date: Fri, 23 Dec 2022 11:44:44 +0000
Message-ID: <207403.c1363884169@nixpkgs.nixlore.dev>
In-Reply-To: <207403@nixpkgs.nixlore.dev>
References: <207403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207403#issuecomment-1363884169
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me a while to find to https://github.com/madler/pigz/blob/cb8a432c91a1dbaee896cd1ad90be62e5d82d452/pigz.1#L204 - this should probably be documented better in the commit message and PR description.
