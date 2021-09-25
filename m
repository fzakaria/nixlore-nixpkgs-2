From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Sat, 25 Sep 2021 20:29:49 +0000
Message-ID: <119638.c927179025@nixpkgs.nixlore.dev>
In-Reply-To: <119638@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#issuecomment-927179025
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 , I finished this up today and squashed the commits. Could you look at this once more?

I also added an option to disable the appstore. It is enabled by default when the `extraApps` feature is used and prevents Nextcloud from updating these apps.

I think some test might also be needed but I don't know how to do that.
