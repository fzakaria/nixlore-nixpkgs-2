From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyqtchart-5.15.3 not supported for interpreter python3.9 ? How can I fix it ?
Date: Sun, 02 Jan 2022 05:14:25 +0000
Message-ID: <153155.c1003665502@nixpkgs.nixlore.dev>
In-Reply-To: <153155@nixpkgs.nixlore.dev>
References: <153155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153155#issuecomment-1003665502
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the line that disables is on anything other than python 2.7
```nix
disabled = !isPy27;
```
