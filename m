From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox, firefox-bin: 111.0.1 -> 112.0; firefox-esr-102: 102.9.0esr -> 102.10.0esr
Date: Tue, 11 Apr 2023 16:14:14 +0000
Message-ID: <225765.c1503696463@nixpkgs.nixlore.dev>
In-Reply-To: <225765@nixpkgs.nixlore.dev>
References: <225765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225765#issuecomment-1503696463
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the attributes should be the `-unwrapped` ones, since strictly speaking `firefox` and `firefox-bin` are just the wrapper, and I'm not sure how ofBorg treated those.
