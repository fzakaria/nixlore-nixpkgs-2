From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbeaver: 22.2.2 -> 22.2.4
Date: Tue, 22 Nov 2022 19:42:19 +0000
Message-ID: <198222.r1190679686@nixpkgs.nixlore.dev>
In-Reply-To: <198222@nixpkgs.nixlore.dev>
References: <198222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198222#pullrequestreview-1190679686
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

a quick looks suggests some dependencies are not pinned in gradle ([eg](https://github.com/dbeaver/dbeaver/blob/devel/product/localRepository/pom.xml#L52)) so the hash will always change. Seems pointless to merge a hash that we will need to update several times a week.
