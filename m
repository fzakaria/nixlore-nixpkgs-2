From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom-stable: init at v1.1
Date: Thu, 23 Mar 2023 19:59:09 +0000
Message-ID: <217250.c1481813616@nixpkgs.nixlore.dev>
In-Reply-To: <217250@nixpkgs.nixlore.dev>
References: <217250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217250#issuecomment-1481813616
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Should the new module in this PR be omitted in favor of using the existing package option under `programs.flashrom.package`?
> > 
> > 
> > Ah you're right, I forgot about this. We should definitely make use of this.
> 
> Even if the name suggests it, flashrom-stable is a fork of flashrom and both projects are not technically related to each other. So both packages shouldn't be related as well. Some resources (e.g. website) are used by both at the moment, but that might change in the future.
> 
> I will finish this PR today.

So you mean, flashrom-stable won't be a drop-in replacement of flashrom in the future?
