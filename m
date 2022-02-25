From: "tanneberger" <tanneberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.gtkme: init at version 1.5.1
Date: Fri, 25 Feb 2022 13:00:00 +0000
Message-ID: <161423.c1050832359@nixpkgs.nixlore.dev>
In-Reply-To: <161423@nixpkgs.nixlore.dev>
References: <161423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161423#issuecomment-1050832359
X-GitHub-Login: tanneberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would make sense to have `gtk3` as a `propagatedBuildInput` because the shared library is also needed downstream.
