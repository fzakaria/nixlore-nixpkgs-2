From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 97: nextcloud-19.0.4: 2 advisories [8.1]
Date: Thu, 10 Dec 2020 19:37:32 +0000
Message-ID: <106212.c742748763@nixpkgs.nixlore.dev>
In-Reply-To: <106212@nixpkgs.nixlore.dev>
References: <106212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106212#issuecomment-742748763
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it's not very clear to me where the issue got fixed: e.g. https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2020-8259 states that the issue is in `19.0.1`, however there were a few releases after it.

As I don't really get where the issue got fixed, I can't just check if the relevant patches got backported.

Also, the recommendation to upgrade to v20 seems a bit weird to me since their [administration manual](https://docs.nextcloud.com/server/latest/admin_manual/release_schedule.html) states that v19 is supposed to be supported until June 2021.

I guess, I'll just contact their support and ask about that. After that I'd file an update PR here :)
