From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: vimPlugins.neon
Date: Sun, 29 Aug 2021 15:51:58 +0000
Message-ID: <136041.c907815359@nixpkgs.nixlore.dev>
In-Reply-To: <136041@nixpkgs.nixlore.dev>
References: <136041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136041#issuecomment-907815359
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you need to do this because the update script defaults to master branch
```diff
- [...] "rafamadriz/neon" [...]
+ [...] "rafamadriz/neon@main" [...]
```
