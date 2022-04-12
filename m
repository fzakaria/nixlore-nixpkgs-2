From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: don't hardcode ssh to reduce rebuild amounts of openssh
Date: Tue, 12 Apr 2022 05:10:08 +0000
Message-ID: <166334.c1096055744@nixpkgs.nixlore.dev>
In-Reply-To: <166334@nixpkgs.nixlore.dev>
References: <166334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166334#issuecomment-1096055744
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's worth mentioning this in the release notes as well, since there may be people that will not have openssh installed systemwide and be surprised by this.

Other than that, reducing the number of rebuilds required is a good goal and I like this change.
