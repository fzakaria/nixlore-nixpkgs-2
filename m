From: "zarthross" <zarthross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloop: 1.4.13 -> 1.5.0
Date: Mon, 02 May 2022 18:57:34 +0000
Message-ID: <171122.c1115248682@nixpkgs.nixlore.dev>
In-Reply-To: <171122@nixpkgs.nixlore.dev>
References: <171122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171122#issuecomment-1115248682
X-GitHub-Login: zarthross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR works with Darwin for me.  It also corrects an issue I've been having on nixpkgs master. with bloop not installing due to the following error:
```
Exception in thread "main" java.nio.file.FileSystemException: /var/empty/Library: Operation not permitted
```

I don't love that bloop has to be downloaded the first time its used with this method, but it at least corrected the above error.
