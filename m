From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_todoist-electron_1.0.9_=E2=86=92_1.1.2?=
Date: Sat, 20 May 2023 12:45:32 +0000
Message-ID: <231111.c1555904249@nixpkgs.nixlore.dev>
In-Reply-To: <231111@nixpkgs.nixlore.dev>
References: <231111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231111#issuecomment-1555904249
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

..._ugh_, upstream is way behind, I checked the appimage with appimage-run:

```
> navigator.appVersion
'5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Todoist/8.2.0 Chrome/100.0.4896.160 Electron/18.3.9 Safari/537.36 TodoistDesktop/8.2.0 TodoistElectronBridge/5'
```

unfortunately, overriding electron_21 with electron_22 seems to break login.

I opened a support ticket (753954) asking if they have plans to update to a newer Electron version any time soon.
