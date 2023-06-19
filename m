From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoist-electron: 1.0.8 -> 8.3.3
Date: Mon, 19 Jun 2023 20:42:52 +0000
Message-ID: <237663.c1597736038@nixpkgs.nixlore.dev>
In-Reply-To: <237663@nixpkgs.nixlore.dev>
References: <237663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237663#issuecomment-1597736038
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the latest appimage, I see:
```javascript
> navigator.appVersion
'5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Todoist/8.3.3 Chrome/112.0.5615.165 Electron/24.3.0 Safari/537.36 TodoistDesktop/8.3.3 TodoistElectronBridge/5'
```
so looks like we are good to move to Electron 24.

I confirmed I can build, run, and login to Todoist using this PR's branch.

Also, looks like the 8.3.3 AppImage is out now, if you want to update the version and hash now.
