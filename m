From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jaeger-client: init 4.6.1
Date: Tue, 05 Oct 2021 20:47:05 +0000
Message-ID: <139316.c934808148@nixpkgs.nixlore.dev>
In-Reply-To: <139316@nixpkgs.nixlore.dev>
References: <139316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139316#issuecomment-934808148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> popped up as inner dependency at OpenStack too

If it is somewhat important/closely related to openstack please add it to the openstack team.

> How do I deal with this?

Try to remove the package entirely. It is archived, obviously unmaintained for over 6 years and looks really unfinished, too.

> threadloop # ImportError: cannot import name 'ThreadLoop' from 'threadloop' (Any clue?)

Also dead for 6 years. Maybe the tests try to import from a wrong location? I am not sure how well ztest works with nixpkgs yet.
