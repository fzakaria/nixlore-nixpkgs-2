From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tzupdate: timezone is not available on your operating system
Date: Sat, 26 Jun 2021 07:05:30 +0000
Message-ID: <127984.c868959842@nixpkgs.nixlore.dev>
In-Reply-To: <127984@nixpkgs.nixlore.dev>
References: <127984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127984#issuecomment-868959842
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sure but people would be confused about why it doesn't work and probably reports "permission denied" because they have `time.timeZone` set 

```
    # We need to have imperative time zone management for this to work.
    # This will give users an error if they have set an explicit time
    # zone, which is better than silently overriding it.
    time.timeZone = null;
```
