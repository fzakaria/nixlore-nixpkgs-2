From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-settings-daemon: fix csd-backlight-helper build, fixes #101128
Date: Thu, 22 Oct 2020 16:12:00 +0000
Message-ID: <101394.c714600741@nixpkgs.nixlore.dev>
In-Reply-To: <101394@nixpkgs.nixlore.dev>
References: <101394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101394#issuecomment-714600741
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're missing a schema for the wrapper
```
./result/libexec/csd-power
(csd-power:17877): GLib-GIO-ERROR **: 12:10:39.813: Settings schema 'org.cinnamon.SessionManager' is not installed
```

cinnamon-session
