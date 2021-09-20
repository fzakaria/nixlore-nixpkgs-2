From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbfd: add libintl dependency for darwin.
Date: Mon, 20 Sep 2021 13:30:29 +0000
Message-ID: <138545.c922930214@nixpkgs.nixlore.dev>
In-Reply-To: <138545@nixpkgs.nixlore.dev>
References: <138545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138545#issuecomment-922930214
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. I think it's implied to be available on linux anyways, but not for darwin (based on a cursory search I did yesterday). I tried adding gettext to *buildinputs and it didn't change anything on linux (same hash when built content-addressed).
