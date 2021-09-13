From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-debug-toolbar: init at 3.2.2
Date: Mon, 13 Sep 2021 19:34:39 +0000
Message-ID: <137662.c918512668@nixpkgs.nixlore.dev>
In-Reply-To: <137662@nixpkgs.nixlore.dev>
References: <137662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137662#issuecomment-918512668
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Have you tried a command along the lines of~

```
python manage.py test --settings=parsifal.settings.tests --verbosity=2
```

~similar to what the project calls @ https://github.com/vitorfs/parsifal/blob/5c7e902b14fb068e5c1a14f7d55a08f2d40779c7/tox.ini#L14 ?~

~From the looks of the projects github actions they start up a postgres instance, so it's possible they'll not get very far without one. Worth a try though.~

Sorry I'm looking at completely the wrong project.
