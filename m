From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel: Enable BTF
Date: Tue, 28 Sep 2021 08:11:09 +0000
Message-ID: <127922.c928958901@nixpkgs.nixlore.dev>
In-Reply-To: <127922@nixpkgs.nixlore.dev>
References: <127922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127922#issuecomment-928958901
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin  your error looks like you run out of disk-space. Make sure $TMPDIR is not pointing to a tmpfs.
