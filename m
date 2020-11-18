From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainer team wanted for looking after pkgsStatic
Date: Wed, 18 Nov 2020 08:09:01 +0000
Message-ID: <103290.c729510480@nixpkgs.nixlore.dev>
In-Reply-To: <103290@nixpkgs.nixlore.dev>
References: <103290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103290#issuecomment-729510480
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I was more thinking of a notification on regression, like the emails hydra used to send.
> 
> Where would be the best place to start on this? Alternatively is it possible to use github issues for this, i.e. the build failure triggers the creation of an issue in which the interested parties are @-mentioned?

I could think of a github action that is run periodically and just checks hydra. Github actions also have the API credentials to open issues.
