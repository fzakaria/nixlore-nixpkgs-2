From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: allow overriding extra R and Python packages
Date: Sun, 22 Jan 2023 16:41:07 +0000
Message-ID: <211941.c1399539048@nixpkgs.nixlore.dev>
In-Reply-To: <211941@nixpkgs.nixlore.dev>
References: <211941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211941#issuecomment-1399539048
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's very weird, if not overridden, it shouldn't change anything, as it's only concatenating an empty array.
> 
> > Also quarto is not longer a part of PATH with your submission.
> 
> What do you mean by that?

As I said: I'm not able to run quarto inside `nixpkgs-review pr 211941`. It is not part of the path. Also your change need a huge amount of memory during the nixpkgs-review command. Also I do not see the needs for the change, because quarto is part of python and R, so it should be added like other packages in one scope.
