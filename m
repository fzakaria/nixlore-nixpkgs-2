From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onagre
Date: Wed, 10 May 2023 18:33:05 +0000
Message-ID: <230604.c1542635398@nixpkgs.nixlore.dev>
In-Reply-To: <230604@nixpkgs.nixlore.dev>
References: <230604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230604#issuecomment-1542635398
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this fails:

```
        Database {
            inner: sled::open(path).unwrap(),
        }
```
Have you tried deleting the `db`, maybe it is in a weird state?
