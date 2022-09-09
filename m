From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcap: update mime types
Date: Fri, 09 Sep 2022 07:51:12 +0000
Message-ID: <188537.c1241629167@nixpkgs.nixlore.dev>
In-Reply-To: <188537@nixpkgs.nixlore.dev>
References: <188537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188537#issuecomment-1241629167
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I am not sure if we should do this or not.
> 
> don't think we should. `application/manifest+json` is an official type but not being included in the package should be raised with upstream instead, and `text/x-component` is a long-obsolete IE specific type for DHTML.

Mailcap hasn't had any updates for over a year now. 
I'm not sure they'll now pay attention PR in upstream.
