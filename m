From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espanso: 0.7.3 -> 2.1.8
Date: Mon, 15 May 2023 17:14:16 +0000
Message-ID: <231062.c1548243625@nixpkgs.nixlore.dev>
In-Reply-To: <231062@nixpkgs.nixlore.dev>
References: <231062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231062#issuecomment-1548243625
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Woow, nice work! :+1: Looks like a good step forward. I guess the wrapping bash script is what is given permissions and not the application itself. Is the wrapping bash script needed for OSX?

Could it be related to https://github.com/espanso/espanso/issues/1375?

---

I've cherry-picked your first commit. Though I wasn't sure about the second one. Wrapping the executable for runtime libraries seems like something is wrong with the search paths during the build. Is it not able to find libraries at runtime?
