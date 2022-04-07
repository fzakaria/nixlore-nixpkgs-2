From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: 3.6.0 -> 3.6.1
Date: Thu, 07 Apr 2022 04:10:45 +0000
Message-ID: <164637.c1091059576@nixpkgs.nixlore.dev>
In-Reply-To: <164637@nixpkgs.nixlore.dev>
References: <164637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164637#issuecomment-1091059576
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When you want to attach a new picture to a channel or group on the profile of the group or channel and you upload the jpg or png file and you activate "done" it is not performed.

Reproduced. Stderr shows,
```
Corrupt JPEG data: premature end of data segment
```

Note sure if it's a regression.
