From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rnote: 0.5.16 -> 0.5.17
Date: Fri, 17 Mar 2023 04:42:29 +0000
Message-ID: <221519.c1473120879@nixpkgs.nixlore.dev>
In-Reply-To: <221519@nixpkgs.nixlore.dev>
References: <221519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221519#issuecomment-1473120879
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. I guess there may be an issue. 

The first time I ran it bare and it just spun for several seconds and I assumed it just wasn't going to do anything smart without specific input and canceled. I did try it again just now:

```
$ rnote
(rnote:57955): GLib-GIO-ERROR **: 23:39:36.894: Settings schema 'com.github.flxzt.rnote' is not installed
Trace/BPT trap: 5
```
