From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbovnc: 2.2.7 -> 3.0, unvendor libs
Date: Sat, 28 May 2022 17:32:17 +0000
Message-ID: <173370.r988542393@nixpkgs.nixlore.dev>
In-Reply-To: <173370@nixpkgs.nixlore.dev>
References: <173370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173370#pullrequestreview-988542393
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have tested this, it works well for my use cases on Linux.

* 3.0 client against 3.0 server works
* 2.2.6 client against 3.0 server works
* 3.0 client against 2.2.6 server works

The upgrade also fixes a key annoying issue with the client in pre-3.0: That there area always scrollbars right and bottom, cutting off the outermost pixels, no matter what size you use (see attached screenshots).

Before:

![image](https://user-images.githubusercontent.com/399535/170836443-2f001ca1-708b-4612-86d1-f87056e29e9d.png)

After:

![image](https://user-images.githubusercontent.com/399535/170836451-59ae4b73-a991-472e-90f1-fea610401467.png)

Reviewed-by: nh2 <nh2@users.noreply.github.com>
