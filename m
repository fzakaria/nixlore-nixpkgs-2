From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-testing: default to latest if it is newer
Date: Wed, 21 Jul 2021 17:31:08 +0000
Message-ID: <130872.c884364063@nixpkgs.nixlore.dev>
In-Reply-To: <130872@nixpkgs.nixlore.dev>
References: <130872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130872#issuecomment-884364063
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about it, but I'd like it to still be accessible, but not the default. If that is a wrong assumption, I'll switch it around.

**EDIT**: I could revert and add a new `linux_latest_testing` and a `linuxPackages_latest_testing`. Maybe that would be the better solution. Of course I'm open to better naming ideas.
