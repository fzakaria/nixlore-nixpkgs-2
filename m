From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix filelight
Date: Sat, 26 Nov 2022 08:25:36 +0000
Message-ID: <202990.c1328005007@nixpkgs.nixlore.dev>
In-Reply-To: <202990@nixpkgs.nixlore.dev>
References: <202990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202990#issuecomment-1328005007
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤔  Does it still print this during startup for you as well?
```
kf.kirigami: Failed to find a Kirigami platform plugin
(and then some other soft-errors)
```

The build log is also still a bit suspicious:
```
-- The following RUNTIME packages have not been found:

 * KF5QQC2DesktopStyle (required version >= 5.94.0)
 * org.kde.kirigami-QMLModule, QML module 'org.kde.kirigami' is a runtime dependency.
 * org.kde.quickcharts-QMLModule, QML module 'org.kde.quickcharts' is a runtime dependency.
```
