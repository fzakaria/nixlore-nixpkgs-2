From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: 1.22.5 -> 1.22.4
Date: Fri, 29 Jan 2021 21:02:31 +0000
Message-ID: <111187.c770048394@nixpkgs.nixlore.dev>
In-Reply-To: <111187@nixpkgs.nixlore.dev>
References: <111187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111187#issuecomment-770048394
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Because every version of flutter from sdk depends on sky_engine any from sdk which is forbidden, flutter from sdk is forbidden.
> > So, because project_test depends on flutter any from sdk, version solving failed.
> 
> What is this error message. I read it 5 times and still don't understand it.

I also don't know, but my suspect is that the `sky_engine` dependency from Flutter is conflicting with `sky_engine` dependency of the project itself (don't know why this is happening).

But it is quite easy to reproduce, go to master and do `flutter create test_project`.
