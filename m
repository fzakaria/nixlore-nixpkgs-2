From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: support fromImage
Date: Fri, 19 Mar 2021 01:53:24 +0000
Message-ID: <115857.r616003832@nixpkgs.nixlore.dev>
In-Reply-To: <115857@nixpkgs.nixlore.dev>
References: <115857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115857#pullrequestreview-616003832
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> TBH I don't think the current read + write + read is much worse than read + read and optimizing it to be read + read will make the code a bit harder to follow.

Agreed, as it stands this looks pretty efficient, and keeping the code simple/readable seems best to me.

Reviewed-by: bhipple <bhipple@users.noreply.github.com>
