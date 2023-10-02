From: "kostek001" <kostek001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Couldn't open links in vscode/ium-fhs with Brave Browser in KDE Plasma.
Date: Mon, 02 Oct 2023 16:14:13 +0000
Message-ID: <258464.c1743312928@nixpkgs.nixlore.dev>
In-Reply-To: <258464@nixpkgs.nixlore.dev>
References: <258464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258464#issuecomment-1743312928
X-GitHub-Login: kostek001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'm using vscodium-fhs.

When I use Firefox as your default browser, the problem does not occur.
Firefox shortcut by default has execution permissions:
![image](https://github.com/NixOS/nixpkgs/assets/69671514/6f34f32a-8a3b-4500-ab2a-cbd871202ef1)

Confirm box in english:
![image](https://github.com/NixOS/nixpkgs/assets/69671514/dca35e08-e335-4cc2-b10b-4e8e25ad087d)

I can't reproduce this with xdg-open, it only happens in vscode/ium-fhs.
On vscode/ium, the problem does not occur.
