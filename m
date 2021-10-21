From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jaeger-client: init 4.6.1
Date: Thu, 21 Oct 2021 23:10:19 +0000
Message-ID: <139316.c949067479@nixpkgs.nixlore.dev>
In-Reply-To: <139316@nixpkgs.nixlore.dev>
References: <139316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139316#issuecomment-949067479
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> popped up as inner dependency at OpenStack too
> If it is somewhat important/closely related to openstack please add it to the openstack team.

I don't remember exactly where. =/

> Also dead for 6 years. Maybe the tests try to import from a wrong location? I am not sure how well ztest works with nixpkgs yet.

I have simplified this PR to avoid adding old python packages. It is for the better. Don't mind the lack of tests. It's a dreadful rabbit hole.
