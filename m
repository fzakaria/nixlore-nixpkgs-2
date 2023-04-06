From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systray-x: init at 0.9.2
Date: Thu, 06 Apr 2023 01:27:14 +0000
Message-ID: <224691.c1498369803@nixpkgs.nixlore.dev>
In-Reply-To: <224691@nixpkgs.nixlore.dev>
References: <224691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224691#issuecomment-1498369803
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure this works?

As I mention in the PR,

> The only catch and last mile I didn't figure out is that thunderbird seems to ignore the files in /run/current-system/sw/lib/mozilla. So after installation, I manually did the following commands and could confirm it works properly:
> ```
> cp /run/current-system/sw/lib/mozilla/native-messaging-hosts/SysTray_X.json ~/.mozilla/native-messaging-hosts
> cp /run/current-system/sw/lib/mozilla/thunderbird-addons/extensions/systray-x@Ximi1970.xpi ~/.thunderbird/${myprofile}/extensions/
> ```
