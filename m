From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi-widevine: 4.10.2449.0 -> 4.10.2557.0
Date: Wed, 04 Jan 2023 12:12:13 +0000
Message-ID: <208534.c1370853071@nixpkgs.nixlore.dev>
In-Reply-To: <208534@nixpkgs.nixlore.dev>
References: <208534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208534#issuecomment-1370853071
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I imagine to auto-bump this with r-ryantm, you can [add an updateScript to this package](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+add+updateScript+in%3Atitle+is%3Aclosed)

Thanks, TIL the `passthru.updateScript` attribute.

> it is actually not clear to me why cannot merge two packages into one if both `vivaldi-widevine` and `widevine-cdm` shares the same source and install the same things (`libwidevinecdm.so`).

That is probably the best thing to do.
