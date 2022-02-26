From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searxng: init at 2022-02-25
Date: Sat, 26 Feb 2022 19:56:11 +0000
Message-ID: <161867.c1052531320@nixpkgs.nixlore.dev>
In-Reply-To: <161867@nixpkgs.nixlore.dev>
References: <161867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161867#issuecomment-1052531320
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe that is the case. Notice how `SEARXNG_SETTINGS_PATH uses value from SEARX_SETTINGS_PATH` isn't considered an `ERROR` while `ERROR:searx: git is not found, fallback to the default version` and `ERROR:searx.webapp: server.secret_key is not changed. Please use something else instead of ultrasecretkey.` are
