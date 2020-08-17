From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages set updates
Date: Mon, 17 Aug 2020 01:06:34 +0000
Message-ID: <95609.c674606551@nixpkgs.nixlore.dev>
In-Reply-To: <95609@nixpkgs.nixlore.dev>
References: <95609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95609#issuecomment-674606551
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I concluded that it will be too much of a pain to pin all failing pytest runs to `pytest5`, so instead I kept the default as pytest5, and just added a `pytest_6` package, and hopefully, we will be able to do the jump later

Only package that I've seen so far requiring pytest>=6 is `pytest-xdist>=2`, which I've done a similar bump/pin where `pytest_xdist` points to the last 1.x release, and a `pytest_xdist_2` points to 2.0.0
