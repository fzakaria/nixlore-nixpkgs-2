From: "IPlayZed" <IPlayZed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications icon missing and theme broken
Date: Thu, 23 Feb 2023 22:46:41 +0000
Message-ID: <103016.c1442530369@nixpkgs.nixlore.dev>
In-Reply-To: <103016@nixpkgs.nixlore.dev>
References: <103016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103016#issuecomment-1442530369
X-GitHub-Login: IPlayZed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you are missing the icons packages (such as `breeze-icons`) that you enable via qt5ct. There are many such icons packages, e.g:
> 
> ```
> nix search icons
> ```

Hi, I have a similar problem, please reopen the issue.

I am on Arch (6.1.12-arch1-1).

I have tried searching for icon packages:
```
❯ paru -Q | grep icons
breeze-icons 5.103.0-1
kemoticons 5.103.0-1
```
I would really want to give a comprehensive bug report, but the whole desktop is broken beyond logic. Some icons show, the scaling is way too big, some styles are reported as installed, but are not, etc. I do not even know where to start. Sometimes KWin crashes, sometimes it restarts. Settings are not saved.

[Here is my journal](https://justpaste.it/aqd6s), there are many crashes and warning at the end coming from KWin and so. [Some screenshots](https://imgur.com/a/mrXPRQM) as well.

I will try not to remove the desktop or touch it if you can reopen the issue.
