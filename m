From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane doesn't see sane-airscan
Date: Sun, 30 Aug 2020 12:51:36 +0000
Message-ID: <96635.c683417028@nixpkgs.nixlore.dev>
In-Reply-To: <96635@nixpkgs.nixlore.dev>
References: <96635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96635#issuecomment-683417028
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to provide debug info so author of sane-airscan can help me, it is neccessary to modify /etc/sane.d/airscan.conf file:
```
[debug]
trace = ~/airscan/trace
enable = true
```

Do you have idea how to do that in NixOS? Modify package of sane-airscan directly (I have local clone of nixpkgs)?
