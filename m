From: "maydayv7" <maydayv7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systembus-notify: introduce module
Date: Fri, 17 Dec 2021 09:50:35 +0000
Message-ID: <130003.c996580755@nixpkgs.nixlore.dev>
In-Reply-To: <130003@nixpkgs.nixlore.dev>
References: <130003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130003#issuecomment-996580755
X-GitHub-Login: maydayv7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an issue: The `systembus-notify` service does not start on user login when `services.earlyoom.enableNotifications = true` using this PR

```shellsession
$ systemctl status --user systembus-notify
○ systembus-notify.service - system bus notification daemon
     Loaded: loaded (/run/current-system/sw/share/systemd/user/systembus-notify.service; linked-runtime; vendor preset: enabled)
     Active: inactive (dead)
```
