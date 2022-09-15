From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flac: 1.3.4 -> 1.4.0
Date: Thu, 15 Sep 2022 05:34:58 +0000
Message-ID: <191208.c1247604096@nixpkgs.nixlore.dev>
In-Reply-To: <191208@nixpkgs.nixlore.dev>
References: <191208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191208#issuecomment-1247604096
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of so many rebuilds, please use branch staging.
The tricky part is how to switch the branch without triggering the maintainer notifications. And I have no answer for that.
I would try to cherry pick your commit to staging, do a force push on your branch und immediately update the "into branch" of this PR. But I am not sure if the force push directly triggers the "package changed analysis and notify maintainer".
Another way could be to close this PR and reopen it after you did the changes.
