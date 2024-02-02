From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trrntzip: init at 1.1
Date: Fri, 02 Feb 2024 13:31:03 +0000
Message-ID: <253132.c1923814428@nixpkgs.nixlore.dev>
In-Reply-To: <253132@nixpkgs.nixlore.dev>
References: <253132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253132#issuecomment-1923814428
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi. Can you do a version bump, please? And I tried this just now... I'm getting this...
> 
> ```shell
> ❯ ./trrntzip ~/Desktop/Test2.zip
> Could not open log file 'error.log'!
> ```

I've bumped to 1.1 . But for me it worked on 1.0 and still works on 1.1 . What exactly is your zip file ? How did you make it ?
I've always tested trrntzip this way:
```
cd /tmp
zip test.zip somefile
trrntzip test.zip
```
