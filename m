From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tmodloader on steam does not start
Date: Sat, 21 Oct 2023 16:31:24 +0000
Message-ID: <248854.c1773848936@nixpkgs.nixlore.dev>
In-Reply-To: <248854@nixpkgs.nixlore.dev>
References: <248854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248854#issuecomment-1773848936
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be related with this issue: https://github.com/tModLoader/tModLoader/issues/2140

I was able to fix it in my case in by going in tModLoader:
> under the Compatibility section, checking the box that says "Force the use of a specific Steam Play compatibility tool" and choosing "Steam Linux Runtime" under the dropdown of options.

As suggested by https://github.com/tModLoader/tModLoader/issues/2140#issuecomment-1116687890.

That issue seems to have been fixed but I don't know if it has landed on nixOS yet, we'd have to check if the problem persists in that fixed version to see if this is a nixOS issue
