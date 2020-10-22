From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-settings-daemon: fix csd-backlight-helper build, fixes #101128
Date: Thu, 22 Oct 2020 16:01:53 +0000
Message-ID: <101394.c714594429@nixpkgs.nixlore.dev>
In-Reply-To: <101394@nixpkgs.nixlore.dev>
References: <101394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101394#issuecomment-714594429
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting

```
Warning: no backlight sources have been configured.
Check org.cinnamon.settings-daemon.plugins.power to configure some.
Could not get or set the value of the backlight: No backlight devices present
```

but my laptop seems to not have any backlight support whatsoever even with `light -S ` so could someone test this with a working backlight?

basically:

```
result/libexec/csd-backlight-helper --get-max-brightness
```
