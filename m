From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.11: git crashes on commits with SSH signatures
Date: Sun, 27 Mar 2022 18:32:19 +0000
Message-ID: <165958.c1079990283@nixpkgs.nixlore.dev>
In-Reply-To: <165958@nixpkgs.nixlore.dev>
References: <165958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165958#issuecomment-1079990283
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/6d6dfc8fdf04b7b187128cea480aa467c80a2a08 - seems like even GitHub cannot verify SSH signatures yet:

![image](https://user-images.githubusercontent.com/7537109/160295021-01363d36-f6dc-450d-8141-e0337463baff.png)

https://github.com/github/feedback/discussions/7744

I guess that makes it pretty useless at the moment (there's `https://github.com/<username>.keys` but still...). However, Git crashing is obviously not ideal, especially for your described `git-log` use case.
But I also think that fixing this in 21.11 is probably not worth it (Git remains very backward compatible so it should be acceptable but it should affect only very few people wit special Git configurations so that probably isn't reason enough).
Anyway, good to know that this is an issue :)
