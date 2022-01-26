From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: Refactor install process with autoPatchelfHook
Date: Wed, 26 Jan 2022 23:57:53 +0000
Message-ID: <154295.c1022712494@nixpkgs.nixlore.dev>
In-Reply-To: <154295@nixpkgs.nixlore.dev>
References: <154295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154295#issuecomment-1022712494
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I just got the reply from Wolfram:

> Thank you for contacting Wolfram Technical Support. A virtual machine will have its own machine ID (MathID) which should have its unique activation key to activate Mathematica or other Wolfram products installed on it. If you would like to do a system transfer, please see:
> 
> https://support.wolfram.com/12412

It seems to me that the only way to test would be doing them on the host. I intend to add some test facilities, perhaps independent from the existing testing framework. What do you think?
