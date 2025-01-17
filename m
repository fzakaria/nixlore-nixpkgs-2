From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: init at 0.24.6
Date: Fri, 17 Jan 2025 16:10:15 +0000
Message-ID: <195231.c2598695001@nixpkgs.nixlore.dev>
In-Reply-To: <195231@nixpkgs.nixlore.dev>
References: <195231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195231#issuecomment-2598695001
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starts like that:

![image](https://github.com/user-attachments/assets/d415f0b1-0a12-4d8a-a10b-1ad6c73728bf)

Entering my instance (https://todo.darmstadt.ccc.de/api/v1) and clicking `CHANGE`. No visual feedback.

For each click on `CHANGE` I see a successful HTTP request against the API, but it will not proceed.

```
"GET /api/v1/info HTTP/2.0" 200 424 "http://127.0.0.1:45735/" "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) vikunja-desktop/0.24.6 Chrome/130.0.6723.170 Electron/33.3.1 Safari/537.36"
```

Edit: Okay, the display changed to this now:

![image](https://github.com/user-attachments/assets/a20a1b61-afa5-4603-8c96-d36e513ce530)
