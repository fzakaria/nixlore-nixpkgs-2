From: "ctem" <ctem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ossia-score: init at 3.1.11
Date: Wed, 28 Sep 2022 10:13:32 +0000
Message-ID: <174802.r1123403092@nixpkgs.nixlore.dev>
In-Reply-To: <174802@nixpkgs.nixlore.dev>
References: <174802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174802#pullrequestreview-1123403092
X-GitHub-Login: ctem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The `suil` package is for the Qt 4 version, but this PR builds score against Qt 5. Without this change, score will still build and run, but custom UI's for LV2 plugins won’t load, instead throwing the following error:
```
suil error: Unable to wrap UI type <http://lv2plug.in/ns/extensions/ui#X11UI> as type <http://lv2plug.in/ns/extensions/ui#Qt5UI>
```
