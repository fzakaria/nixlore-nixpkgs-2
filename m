From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] ant: 1.10.2 -> 1.10.9 [20.03]
Date: Sat, 21 Nov 2020 04:05:45 +0000
Message-ID: <102838.c731504652@nixpkgs.nixlore.dev>
In-Reply-To: <102838@nixpkgs.nixlore.dev>
References: <102838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102838#issuecomment-731504652
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They won't commit because the git log history for that file looks like this:
```
commit 89cd50903d2eebf8c7ba821b54a1665cc232db0a (origin/update_ant_1.10.9)
Author: Red Davies <red@infect.me>
Date:   Wed Nov 4 21:07:36 2020 +0000

    ant: 1.10.8 -> 1.10.9

commit c7224f12c37bc90b452591cd597e1ac8f160d9c9
Author: Daniel Șerbănescu <daniel@serbanescu.dk>
Date:   Sun Aug 16 17:19:35 2020 +0200

    ant: 1.10.2 -> 1.10.8

commit 84cf00f98031e93f389f1eb93c4a7374a33cc0a9
Author: Michael Reilly <OmnipotentEntity@gmail.com>
Date:   Tue Mar 31 21:11:51 2020 -0400

    treewide: Per RFC45, remove all unquoted URLs

```
84cf00f9 has never been applied to 20.03 and since that has changes for 9,648 files I can't really apply that one first.

I don't know how to proceed.
