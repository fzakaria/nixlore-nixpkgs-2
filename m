From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] amaranth{,-soc,-boards}: update and rename from nmigen, glasgow: unstable-2021-03-02 -> unstable-2021-12-12
Date: Tue, 11 Jan 2022 08:58:01 +0000
Message-ID: <153163.c1009729418@nixpkgs.nixlore.dev>
In-Reply-To: <153163@nixpkgs.nixlore.dev>
References: <153163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153163#issuecomment-1009729418
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think `throw` is a good solution, here. `nmigen` is not available on the system, but the packaging system knows about something that functions well in its place. Why shouldn't it help the user?
> 
> It's not automatically masquerading one package as another, it's simply informing the user that an alternative exists.

I agree. It's important to note that we are not "creating aliases" - It's just an informational message and manual configuration changes will be required. Even with aliases, there have been prior arts in other distributions where aliases to compatible or technically equivalent packages are added. Examples include Debian's  `mysql` -> `mariadb` (compatible), and historically `firefox` -> `iceweasel` (equivalent).

Either way, it doesn't really matter - I don't see us carrying M-Labs' version of nMigen, with or without the throw message.
