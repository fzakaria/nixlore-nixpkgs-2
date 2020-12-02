From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.py-air-control: init at 2.1.0
Date: Wed, 02 Dec 2020 09:17:49 +0000
Message-ID: <105078.c737100695@nixpkgs.nixlore.dev>
In-Reply-To: <105078@nixpkgs.nixlore.dev>
References: <105078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105078#issuecomment-737100695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests create some servers, which in turn create a bunch of threads. Maybe the failed tests leave behind some lingering non-daemon threads which prevent pytest to shut down properly.
>
> In any case, since all these tests fail on darwin and they take more than 10 minutes I will just disable them.

Yeah, we do not want to waste reviewers and builders time with that. 

> I will try to contribute some fast and robust unit tests to both `coapthon3` and `py-air-control` projects. We can then invoke only the unit tests rather than these slow and brittle integration tests.

This won't block the PR but great that you try to improve the project.
