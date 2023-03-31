From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadd-notification-center: 2022-04-20 -> 2022-11-07 and build from source
Date: Fri, 31 Mar 2023 17:49:10 +0000
Message-ID: <156621.c1492369653@nixpkgs.nixlore.dev>
In-Reply-To: <156621@nixpkgs.nixlore.dev>
References: <156621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156621#issuecomment-1492369653
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased my old update, I am going to refrain from updating to the latest upstream commit because when running the latest I notice:
```
notificationDaemon started
deadd-notification-center: /etc/xdg/deadd/deadd.css: openFile: does not exist (No such file or directory)
```
It does not properly fall back to searching the user's local config folder. This PR still provides building from source and a newer version than what is currently packaged which is preferable.

I will update to the latest commit when I get the time to look into why the fall back of the user's local config is not working. (In a different PR is that is OK with all.)
