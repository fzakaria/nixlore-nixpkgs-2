From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systray-x: init at 0.9.2
Date: Thu, 06 Apr 2023 02:17:04 +0000
Message-ID: <224691.c1498399260@nixpkgs.nixlore.dev>
In-Reply-To: <224691@nixpkgs.nixlore.dev>
References: <224691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224691#issuecomment-1498399260
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it should remove the extensions and just package the binary.

I am fine with removing the extension, which is systray-x@Ximi1970.xpi.
However, we still need the /run/current-system/sw/lib/mozilla/native-messaging-hosts/SysTray_X.json file to tell thunderbird to load the binary. When I look in that folder, I also have a file called `org.kde.plasma.browser_integration.json`, I think it works with Firefox. So we have a package doing this type of installation already, but not for thunderbird so far.
