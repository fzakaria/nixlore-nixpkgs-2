From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Sat, 04 Dec 2021 13:06:25 +0000
Message-ID: <142698.c986024465@nixpkgs.nixlore.dev>
In-Reply-To: <142698@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#issuecomment-986024465
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, looking at the MouseInfo `setup.py`, I think you will need to patch it to relax its dependencies:

https://github.com/asweigart/mouseinfo/blob/master/setup.py#L37-L44

I think we can change only too:

```
'Pillow'
```

Without the Python version check.
