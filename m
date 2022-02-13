From: "rytec-nl" <rytec-nl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Sun, 13 Feb 2022 14:39:43 +0000
Message-ID: <153072.c1038163467@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#issuecomment-1038163467
X-GitHub-Login: rytec-nl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay in progess, life happened :). I processed you comments and also relocated all etc files to `/etc/NX`. The only thing I'm not sure about is that the nx processes need write access there. For now I did: 
``` 
chown nx:nx /etx/NX
``` 
but that does not feel as the right thing to do. Would you know of a better solution? I know of at least these two files that it creates and writes:
```
/etc/NX/sshstatus
/etc/NX/usb.db.lock
```

I also rebased on master and applied your version update :).
