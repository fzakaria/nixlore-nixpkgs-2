From: "ricochet" <ricochet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Except from https://tip.golang.org/doc/go1.17
Date: Thu, 06 Jan 2022 21:16:45 +0000
Message-ID: <144667.c1006940887@nixpkgs.nixlore.dev>
In-Reply-To: <144667@nixpkgs.nixlore.dev>
References: <144667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144667#issuecomment-1006940887
X-GitHub-Login: ricochet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

go 1.17 may not be portable across different go versions, but go 1.16 will be EOL next month (when 1.18 releases).

1.15 is EOL and should be removed.

There isn't a remediation for this problem correct? The only answer I see is to move the versions forward with breaking changes.
