From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Sat, 23 Apr 2022 02:39:43 +0000
Message-ID: <169447.c1107309204@nixpkgs.nixlore.dev>
In-Reply-To: <169447@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#issuecomment-1107309204
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run `nix-build -A peazip` then

```
$ /nix/store/iv3ik33w16948b5h2xhicljdrwdfhai3-peazip-8.6.0/bin/peazip 
TControl.ChangeBounds test(1)LabelConf:TLabel Old=775,0,0,15 New=775,2036762873,0,15 Real=775,2036762873,0,15
TControl.ChangeBounds test(2)LabelConf:TLabel Old=775,0,0,15 New=775,2036762873,0,15 Real=775,2036762873,0,15
TControl.ChangeBounds test(3)LabelConf:TLabel Old=775,0,0,15 New=775,2036762873,0,15 Real=775,2036762873,0,15
TControl.ChangeBounds test(4)LabelConf:TLabel Old=775,0,0,15 New=775,2036762873,0,15 Real=775,2036762873,0,15
TControl.ChangeBounds test(1)LabelConf:TLabel Old=775,2036762873,0,15 New=775,2036762873,3,15 Real=775,2036762873,3,15
TControl.ChangeBounds test(2)LabelConf:TLabel Old=775,2036762873,0,15 New=775,2036762873,3,15 Real=775,2036762873,3,15
TControl.ChangeBounds test(3)LabelConf:TLabel Old=775,2036762873,0,15 New=775,2036762873,3,15 Real=775,2036762873,3,15
TControl.ChangeBounds test(4)LabelConf:TLabel Old=775,2036762873,0,15 New=775,2036762873,3,15 Real=775,2036762873,3,15
```

I don't know what the defference is.
