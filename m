From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Platformio does not work with esp-idf feature
Date: Mon, 02 Oct 2023 15:50:47 +0000
Message-ID: <227230.c1743273729@nixpkgs.nixlore.dev>
In-Reply-To: <227230@nixpkgs.nixlore.dev>
References: <227230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227230#issuecomment-1743273729
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt if i understood it correctly the issue is related to esphome, not platformio per se. I actually do care (and use) esphome with platformio backend but for this issue i lack the insight on how to get a fix here.

esphome works when the default framework is chosen, maybe it would be useful to add the caveat. There are other issues with upstream platformio which i personally encountered ( https://github.com/platformio/platformio-core/issues/1638 ) and it feels a bit like upstream is not eager to follow up on "niche" issues like these.
