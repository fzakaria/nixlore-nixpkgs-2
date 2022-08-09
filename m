From: "orbistertius" <orbistertius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VS Code: Retry as Sudo doesn't work since 1.70
Date: Tue, 09 Aug 2022 21:23:01 +0000
Message-ID: <185662.c1209909553@nixpkgs.nixlore.dev>
In-Reply-To: <185662@nixpkgs.nixlore.dev>
References: <185662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185662#issuecomment-1209909553
X-GitHub-Login: orbistertius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Searching for "User did not grant permission" brings this: microsoft/vscode#80516.
So I was able to reproduce the error message  entering, three times, a wrong password in the polkit authentication dialog, then in VS Code I got the "user did not grant permission" message:

![Selection_005](https://user-images.githubusercontent.com/1592773/183761862-1d792a28-2ccb-452d-9b55-917285faf43e.png)
