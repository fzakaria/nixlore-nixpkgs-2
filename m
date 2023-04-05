From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meraki: init at 1.30.0
Date: Wed, 05 Apr 2023 01:10:34 +0000
Message-ID: <222268.c1496790740@nixpkgs.nixlore.dev>
In-Reply-To: <222268@nixpkgs.nixlore.dev>
References: <222268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222268#issuecomment-1496790740
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thank you so much. I'm guessing gnome-extensions-cli would be mergeable as well once that passes?
> 
> I'll give it another review in a few minutes. It might still need the `typer` stuff removed and need unused args at the top removed too

I went ahead and removed typer. The rest appear to be referenced/used in the file.
