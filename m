From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: patch to force single-threaded mode if reproducibility is desired
Date: Sun, 14 May 2023 07:40:21 +0000
Message-ID: <231768.c1546831678@nixpkgs.nixlore.dev>
In-Reply-To: <231768@nixpkgs.nixlore.dev>
References: <231768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231768#issuecomment-1546831678
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great find! Does this slow down the kernel build or is the parallelism inconsequential here?

> > Unless there's any reason to hurry let's give upstream a couple of days to reply (at least Arnaldo does this for work so we should wait for weekdays); otherwise LGTM
> 
> No objection, I don't think there's any hurry. @raboof any particular timeline we should try to keep in mind re: reproducible builds and 23.05 release?

I don't think we expect to fix #188978 for 23.05, so I agree there's no hurry and we can take this at its 'natural pace' :+1:
