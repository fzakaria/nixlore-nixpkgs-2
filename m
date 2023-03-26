From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komikku: init at 1.15.0
Date: Sun, 26 Mar 2023 15:18:26 +0000
Message-ID: <220440.c1484128492@nixpkgs.nixlore.dev>
In-Reply-To: <220440@nixpkgs.nixlore.dev>
References: <220440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220440#issuecomment-1484128492
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like your patch does not overlap https://gitlab.com/valos/Komikku/-/merge_requests/195 at all

IDK, things may changed within the past two months. `WebKit.WebContext` doesn't even have a `get_website_data_manager()` method now. All I know is the app launches and [`make test`](https://github.com/NixOS/nixpkgs/files/11072029/testwebkitgtk6.txt) doesn't report any new failures compared to [the result of webkit2gtk-5.0's](https://github.com/NixOS/nixpkgs/files/11072030/testwebkitgtk5.txt). This however raises a new question: is webkitgtk-6.0's API stable yet?
