From: "koslambrou" <koslambrou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: can't change cache and log directories
Date: Tue, 01 Sep 2020 18:36:58 +0000
Message-ID: <96191.c685059129@nixpkgs.nixlore.dev>
In-Reply-To: <96191@nixpkgs.nixlore.dev>
References: <96191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96191#issuecomment-685059129
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin I tried your configuration. At first, I'm getting the following error:

```
nginx: [emerg] open() "/home/user/nginx_test/logs/error.log" failed (2: No such file or directory)
```

But after creating the directory with `mkdir /home/user/nginx_test/logs`, it seems to work.
