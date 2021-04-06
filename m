From: "aaschmid" <aaschmid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmlint: darwin.support
Date: Tue, 06 Apr 2021 21:23:42 +0000
Message-ID: <118461.c814448851@nixpkgs.nixlore.dev>
In-Reply-To: <118461@nixpkgs.nixlore.dev>
References: <118461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118461#issuecomment-814448851
X-GitHub-Login: aaschmid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the code, you are right:
```
# On non-GNU systems we need GNU Gettext for libintl.
libintl = if stdenv.hostPlatform.libc != "glibc" then gettext else null;
```

However, I cannot tell if `platforms.linux` is always GNU.

Changes done, thanks again I like it much more now ;-)
