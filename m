From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gns3-server`: Could not find a version that satisfies the requirement async-timeout==3.0.1
Date: Sat, 11 Dec 2021 17:45:05 +0000
Message-ID: <150269.c991726313@nixpkgs.nixlore.dev>
In-Reply-To: <150269@nixpkgs.nixlore.dev>
References: <150269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150269#issuecomment-991726313
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`async-timeout` was updated to 4.0.1 a while back. `gns3` is pinning most of it's dependencies thus the issue.

Looks like that `gns3` could need an update (available 2.2.18, upstream 2.2.27).
