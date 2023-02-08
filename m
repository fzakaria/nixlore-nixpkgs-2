From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torq: build frontend
Date: Wed, 08 Feb 2023 14:07:02 +0000
Message-ID: <215288.c1422653411@nixpkgs.nixlore.dev>
In-Reply-To: <215288@nixpkgs.nixlore.dev>
References: <215288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215288#issuecomment-1422653411
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am pretty confident that `postInstall` in `torq-frontend` does not do what it's expected to do on `darwin-*`:

```
cp: cannot stat '/build/web/build': No such file or directory
```
