From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kdeApplications: 20.08.1 -> 20.08.2
Date: Fri, 30 Oct 2020 02:57:44 +0000
Message-ID: <101906.c719140298@nixpkgs.nixlore.dev>
In-Reply-To: <101906@nixpkgs.nixlore.dev>
References: <101906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101906#issuecomment-719140298
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In general I think it'd be best to cook this in #101369 .
> 
> Sure, feel free to include this as part of the other PR.

Actually, come to think of it, I think we should just go ahead and get this in. I dropped the `ffmpeg-full` -> `ffmpeg` changes as ffmpeg-full was fixed separately but just haven't pushed that branch yet.

Otherwise, unless you have strong objections @doronbehar, I'll go ahead later today and merge this to avoid having too many pending PRs around the same area and as the 5.15 change is going to take some time by the looks of it.
