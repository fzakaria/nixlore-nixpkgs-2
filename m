From: "kidonng" <kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fnm: init at 1.26.0
Date: Sun, 08 Aug 2021 14:44:52 +0000
Message-ID: <130788.c894808229@nixpkgs.nixlore.dev>
In-Reply-To: <130788@nixpkgs.nixlore.dev>
References: <130788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130788#issuecomment-894808229
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most tests failed due to network problem:

```
Installing Node v8.11.3 (x64)
error: Can't download the requested binary: HttpError: error sending request for url (https://nodejs.org/dist/v8.11.3/node-v8.11.3-linux-x64.tar.xz): error trying to connect: dns error: failed to lookup address information: Name or service not known
```

So I just disabled the test entirely.
