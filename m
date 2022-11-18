From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gpxsee: 11.6 -> 11.8
Date: Fri, 18 Nov 2022 11:30:40 +0000
Message-ID: <201440.c1319880126@nixpkgs.nixlore.dev>
In-Reply-To: <201440@nixpkgs.nixlore.dev>
References: <201440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201440#issuecomment-1319880126
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> preConfigure blows up with qt6, but just for my understanding, how can you tell that the translations are gone? Do you set the language via the LANG env var?

@peterhoeg Yes, if your system `LANG=en`, you can run with different locale `LANG=fi gpxsee`. Or just check `$out/share/gpxsee/translations` folder, it should contain actual translation files.
