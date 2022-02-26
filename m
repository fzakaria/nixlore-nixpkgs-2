From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searxng: init at 2022-02-25
Date: Sat, 26 Feb 2022 19:46:44 +0000
Message-ID: <161867.c1052519593@nixpkgs.nixlore.dev>
In-Reply-To: <161867@nixpkgs.nixlore.dev>
References: <161867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161867#issuecomment-1052519593
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may not be not loading the settings file, then. Probably it has something to do with:
```
searx-run[255208]: SEARXNG_SETTINGS_PATH uses value from SEARX_SETTINGS_PATH
```
