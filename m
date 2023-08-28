From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prowlarr service: allow setting user and group
Date: Mon, 28 Aug 2023 07:51:14 +0000
Message-ID: <236428.c1695207779@nixpkgs.nixlore.dev>
In-Reply-To: <236428@nixpkgs.nixlore.dev>
References: <236428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236428#issuecomment-1695207779
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In general, we should avoid static users/groups and use `DynamicUser` if possible.
> 
> That doesn't work for services that share data and leaves the files with undescriptive owner/group behind when the service stops. Chowning thousands of files is also not particular fast.

That does not apply to this service.
