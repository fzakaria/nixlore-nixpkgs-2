From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 11 Jul 2021 02:46:19 +0000
Message-ID: <129506.c877732383@nixpkgs.nixlore.dev>
In-Reply-To: <129506@nixpkgs.nixlore.dev>
References: <129506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129506#issuecomment-877732383
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hypothesis.errors.Flaky: Hypothesis test_find_inputs(data=[('A', 0, 0)]) produces unreliable results: Falsified on the first call but did not on a subsequent one

Hm, that looks a bit odd and might be a bug with hypothesis, maybe use a newer version? Btw. let's head over to https://github.com/NixOS/nixpkgs/pull/129903 since I don't want to flood people with totally unrelated notifications.
