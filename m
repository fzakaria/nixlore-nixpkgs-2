From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq: init at 1.7.0
Date: Fri, 23 Apr 2021 23:03:24 +0000
Message-ID: <119038.c825984542@nixpkgs.nixlore.dev>
In-Reply-To: <119038@nixpkgs.nixlore.dev>
References: <119038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119038#issuecomment-825984542
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed an insane amount of resident memory usage (5.6 GB) I mentioned this on twitter and the bisq folks suggested:

https://twitter.com/bisq_network/status/1385729925563355138

`JAVA_TOOL_OPTIONS="-XX:MaxRAM=4g" bisq-desktop`

which brought the memory usage down to 1.7GB

maybe something to consider adding to the launch script?
