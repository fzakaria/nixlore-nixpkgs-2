From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Platformio does not work with esp-idf feature
Date: Mon, 02 Oct 2023 15:55:34 +0000
Message-ID: <227230.c1743281549@nixpkgs.nixlore.dev>
In-Reply-To: <227230@nixpkgs.nixlore.dev>
References: <227230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227230#issuecomment-1743281549
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AIUI the issue is that we don't support all modules that platformio offers.

Platformio is modular, and we only package `platformio-core` and platformio then fetches additional modules as needed.

ESPHome by default uses the arduino module and that works. This issue is about using esp-idf, which requires a different module, for which the packaging of `platformio-core` does not work.
