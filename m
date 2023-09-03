From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpxsee: 13.4 -> 13.7
Date: Sun, 03 Sep 2023 06:59:19 +0000
Message-ID: <252466.c1704030180@nixpkgs.nixlore.dev>
In-Reply-To: <252466@nixpkgs.nixlore.dev>
References: <252466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252466#issuecomment-1704030180
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sikmir I pushed some changes, is it ok for you?

Let's remove broken on darwin `qtpbfimageplugin` from `buildInputs` instead? That's only optional runtime dependency. So gpxsee build will be OK on darwin.
