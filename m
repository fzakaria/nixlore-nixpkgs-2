From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/89] vimPlugins.mini-nvim: init at 2021-12-17
Date: Mon, 20 Dec 2021 16:07:26 +0000
Message-ID: <151300.c998061840@nixpkgs.nixlore.dev>
In-Reply-To: <151300@nixpkgs.nixlore.dev>
References: <151300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151300#issuecomment-998061840
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should do something, like:

```console
git remote add upstream https://github.com/NixOS/nixpkgs.git
git pull --rebase upstream master
```

Also you want to remove all other commits except for your own change: "vimPlugins.mini-nvim: init at 2021-12-17". "vimPlugins update" and "vimPlugins: resolve github repository redirects" should have already landed into `master`.
