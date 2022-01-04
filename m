From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul: 1.10.3 -> 1.11.1
Date: Tue, 04 Jan 2022 21:37:56 +0000
Message-ID: <153508.c1005189196@nixpkgs.nixlore.dev>
In-Reply-To: <153508@nixpkgs.nixlore.dev>
References: <153508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153508#issuecomment-1005189196
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 thank you for your feedback :)

> In any case, where did you get the info about

from https://github.com/hashicorp/consul/issues/9852, even though looking at the related PR it only builds the binary. I am unable to get it to build from 1.10.3 (I will test latest tag in 1.10.x branch to see if that works on darwin/arm64, to see if there is something that could be backported).

> Please split this into a separate commit in the same PR, so that if the consul commit has to be reverted for some reason, you stay in this list.

Done.
