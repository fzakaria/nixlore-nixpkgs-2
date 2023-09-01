From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: init at 3.71.16
Date: Fri, 01 Sep 2023 04:38:36 +0000
Message-ID: <241992.c1702146202@nixpkgs.nixlore.dev>
In-Reply-To: <241992@nixpkgs.nixlore.dev>
References: <241992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241992#issuecomment-1702146202
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abueide Was wondering the same thing. I think I found our answers - https://github.com/beeper/todesktop-maubot/blob/696184e59f21f7b8f63b4221e57f1270ea461722/base-config.yaml#L15

https://github.com/beeper/todesktop-maubot/blob/696184e59f21f7b8f63b4221e57f1270ea461722/beeper_todesktop.py#L29

This seems to work: `https://download.todesktop.com/2003241lzgn20jd/Beeper%203.74.4%20-%20Build%20230831sayxgsxpp-x64.dmg`

Names a bit clunkier with spaces but I just manually downloaded the mac version and yoinked the file name from it
