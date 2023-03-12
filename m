From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cardinal: Communication error with the JACK server
Date: Sun, 12 Mar 2023 20:35:04 +0000
Message-ID: <220890.c1465293507@nixpkgs.nixlore.dev>
In-Reply-To: <220890@nixpkgs.nixlore.dev>
References: <220890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220890#issuecomment-1465293507
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I remember correctly, it used to work with pipewire-jack, but not with real jack.
I thought these lines fixed it: https://github.com/NixOS/nixpkgs/commit/1d9a8291340ae36491886927a1c79f6c0c1bd1d7#diff-d8a890eac9100028bbe21721a101847f80eec687010e3b662b67c3e6a9e0f18bR73
But it turns out they also broke pipewire-jack. (I get the same output as you on my system when I'm running pipewire-jack)


Not sure how to make both work.
