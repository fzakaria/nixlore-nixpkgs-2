From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Fix the chromedriver version
Date: Sun, 27 Aug 2023 20:28:51 +0000
Message-ID: <251760.c1694755055@nixpkgs.nixlore.dev>
In-Reply-To: <251760@nixpkgs.nixlore.dev>
References: <251760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251760#issuecomment-1694755055
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, for the future: Feel free to ask such questions then ;)
(I'll try to answer any questions although, unfortunately, I've became quite unresponsive as I currently lack time/priority for Nixpkgs (hopefully it'll get better at some point) - sorry about that btw - I noticed your PRs and really like/appreciate them but didn't get around to reviewing and merging them (I guess I should've at least wrote brief comments as I did at least glance over them); the quick backstory: I never intended to maintain Chromium but had to take over as we needed a new maintainer and I got too impatient waiting for security updates. I'd say it worked out pretty good for years but I lack the time to maintain it properly since I finished studying and I'm trying to reduce my involvement for a while now (https://github.com/NixOS/nixpkgs/issues/197609))

Anyway, AFAIK we do indeed lack ChromeDriver tests in Nixpkgs. I never ran any manual tests and that should be fine (not ideal but if it becomes an issue then some users should step up and write tests and/or become ChromeDriver maintainers). I'm not sure if updating it caused any issues since I've handled them but not updating it does cause issues as the ChromeDriver version must match the Chromium version. So please just include it in the commit next time.
