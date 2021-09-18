From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: writeResholve and writeResholveBin
Date: Sat, 18 Sep 2021 16:43:07 +0000
Message-ID: <138442.c922337783@nixpkgs.nixlore.dev>
In-Reply-To: <138442@nixpkgs.nixlore.dev>
References: <138442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138442#issuecomment-922337783
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for poking at this. I know there's demand for them but haven't had the bandwidth + a good use-case to drive decisions.

I've assumed we'd need to extract the input-validation and invocation-building functions from resholvePackage, so that it's easier to re-combine them to support other uses.

I'll take a look at that shortly, and hopefully be able to report back with a new branch in the resholve repo.
