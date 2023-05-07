From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains/update.py: Fix products with missing channels
Date: Sun, 07 May 2023 00:38:40 +0000
Message-ID: <196857.c1537254303@nixpkgs.nixlore.dev>
In-Reply-To: <196857@nixpkgs.nixlore.dev>
References: <196857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196857#issuecomment-1537254303
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @nkprince007, for me it seems there is no product without channel/it's not intended anymore from the xml schema? Can you check/explain if the change is still needed or otherwise can we close the PR? ✌🏻 

For me it seems to be that we need to remove "Gateway" from `if all(x not in channel["@name"] for x in ["EAP" "Gateway"]):` to not have invalid output currently.
