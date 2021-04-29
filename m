From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdeltachat: init at 1.54.0
Date: Thu, 29 Apr 2021 16:54:06 +0000
Message-ID: <121151.c829428338@nixpkgs.nixlore.dev>
In-Reply-To: <121151@nixpkgs.nixlore.dev>
References: <121151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121151#issuecomment-829428338
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, hitting Ctrl+Q results in
```
src/scheduler.rs:120: shutting down inbox loop
src/scheduler.rs:242: shutting down simple loop
src/scheduler.rs:242: shutting down simple loop
src/scheduler.rs:292: shutting down smtp loop
NO MORE EVENTS!
[1]    241522 segmentation fault (core dumped)  ./result/bin/kdeltachat
```
