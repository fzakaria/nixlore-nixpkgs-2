From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.apache-beam` build failure on x86_64-linux as of `b5917942`
Date: Fri, 27 Jan 2023 06:47:39 +0000
Message-ID: <212864.c1406093120@nixpkgs.nixlore.dev>
In-Reply-To: <212864@nixpkgs.nixlore.dev>
References: <212864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212864#issuecomment-1406093120
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> duplicate #212691

good point. I think this is caused by the buildPhase logging now reporting the completion time which it did not do previously afaik. I'll try to put together a fix tomorrow
