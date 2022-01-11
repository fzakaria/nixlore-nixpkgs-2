From: "char" <char@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] amaranth{,-soc,-boards}: update and rename from nmigen, glasgow: unstable-2021-03-02 -> unstable-2021-12-12
Date: Tue, 11 Jan 2022 02:15:09 +0000
Message-ID: <153163.c1009537167@nixpkgs.nixlore.dev>
In-Reply-To: <153163@nixpkgs.nixlore.dev>
References: <153163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153163#issuecomment-1009537167
X-GitHub-Login: char
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `throw` is a good solution, here. `nmigen` is not available on the system, but the packaging system knows about something that functions well in its place. Why shouldn't it help the user?

It's not automatically masquerading one package as another, it's simply informing the user that an alternative exists.
