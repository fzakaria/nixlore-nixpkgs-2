From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Confusion about Lebanon DST change in tzdata-2023b
Date: Mon, 27 Mar 2023 09:24:20 +0000
Message-ID: <223323.c1484804834@nixpkgs.nixlore.dev>
In-Reply-To: <223323@nixpkgs.nixlore.dev>
References: <223323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223323#issuecomment-1484804834
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Neither have made it to staging-next yet

That's why I wrote "just make sure staging/staging-22.11 don't get merged into the -next branches as long as the DST situation is unclear.". At the moment everything is still not bad, but we should e.g. not blindly proceed with the next staging-next cycles today (or the coming days, depending on how long it takes to clarify the DST situation).

> Also, why is this labeled with security?

tzdata is usually released  with elevated priority, since it affects time and how time is displayed. This issue intends to raise awareness and prevent the branches to reach *-next. If you think it is mislabeled, you can of course remove it.
