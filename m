From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-frameworks: 5.94 -> 5.95
Date: Mon, 13 Jun 2022 13:03:47 +0000
Message-ID: <177475.c1153888018@nixpkgs.nixlore.dev>
In-Reply-To: <177475@nixpkgs.nixlore.dev>
References: <177475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177475#issuecomment-1153888018
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try this with plasma 5.24 and frameworks 5.94 (or later) and notice there are no plasma themes:

```
$ plasma-apply-desktoptheme –list-themes
You have the following Plasma themes on your system:
```

While you can toggle between light and dark, the plasma desktop themes list is blank. With 5.93 you see all the system-installed plasma themes.
