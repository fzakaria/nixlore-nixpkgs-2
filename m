From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: make gzipped docker images faster to update by rsync
Date: Fri, 23 Dec 2022 12:04:27 +0000
Message-ID: <207403.c1363896956@nixpkgs.nixlore.dev>
In-Reply-To: <207403@nixpkgs.nixlore.dev>
References: <207403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207403#issuecomment-1363896956
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit doesn't include any description, does it?

I would have expected something like

> This passes `--rsyncable` / `-R` to `pigz` for input-determined block locations, to improve rsync-ability.
