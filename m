From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `keyd` only remaps laptop keyboard
Date: Sun, 16 Apr 2023 06:34:40 +0000
Message-ID: <226346.c1510112573@nixpkgs.nixlore.dev>
In-Reply-To: <226346@nixpkgs.nixlore.dev>
References: <226346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226346#issuecomment-1510112573
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mini update. I found that everything works fine if I plug in the keyboard before turning on the laptop. But if you connect after that, it will not work.
As a temporary workaround, you can restart the `keyd` service (`sudo systemctl restart keyd` or `backspace+escape+enter`) after connecting, this will also work.
And if you also have a problem where the keyboard stops working completely, try `backspace+escape+enter`:
> Note: It is possible to render your machine unusable with a bad config file. Should you find yourself in this position, the special key sequence backspace+escape+enter should cause keyd to terminate.

Although it says that `keyd` will terminate, but in my case it just starts working properly.
