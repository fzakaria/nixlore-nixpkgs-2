From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Wed, 03 Mar 2021 17:49:10 +0000
Message-ID: <94032.c789931230@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-789931230
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexanderwatanabe I'd be surprised if that didn't use the same functionality of being able to unpack the installer using `bsdtar` that we've seen in the arch build (and as such would be broken on DR17), but if it works it might definitely be worth investigation.
