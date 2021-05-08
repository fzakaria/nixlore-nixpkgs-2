From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.apache-airflow: 1.10.5 -> 1.10.14
Date: Sat, 08 May 2021 13:18:26 +0000
Message-ID: <106696.c835360491@nixpkgs.nixlore.dev>
In-Reply-To: <106696@nixpkgs.nixlore.dev>
References: <106696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106696#issuecomment-835360491
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking another look at this for https://github.com/NixOS/nixpkgs/issues/122042, @drewrisinger are you still available to rebase?  It looks like the only outstanding merge concern a few months ago was missing maintainers on a few python dependencies.  You can add me to those.  

In the meantime there's been an Airflow 2.0.X release, which seems to change around some dependencies:
http://airflow.apache.org/docs/apache-airflow/stable/changelog.html

I'd be fine with rebasing/polishing this PR as-is and merging, since it seems strictly better than what we have currently; but going to 2.X would be nice at some point too.  It's a shame the dependency closure of Airflow is such a mess.
