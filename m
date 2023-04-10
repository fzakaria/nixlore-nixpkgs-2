From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playwright: 1.27.1 -> 1.31.1
Date: Mon, 10 Apr 2023 07:08:20 +0000
Message-ID: <214939.c1501482132@nixpkgs.nixlore.dev>
In-Reply-To: <214939@nixpkgs.nixlore.dev>
References: <214939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214939#issuecomment-1501482132
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for taking so long to review this…
We've had this discussion before here: https://github.com/microsoft/playwright/issues/5501 It would be nice to get some feedback from the Playwright maintainers, maybe we can include a small subset of their patches to get it to work. As for Darwin, I'll try to get around to testing it again… As far as I remember, the Playwright-provided binaries (which you also get when running `playwright install`) should work as-is there. Since it depends on system stuff anyway, I would argue it isn't really that reproducible anyway when using the browser bundle on Darwin so it should be fine to just drop it.
