From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: django is causing diskcache to be disabled in Python
Date: Tue, 18 Aug 2020 02:46:05 +0000
Message-ID: <95725.c675216834@nixpkgs.nixlore.dev>
In-Reply-To: <95725@nixpkgs.nixlore.dev>
References: <95725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95725#issuecomment-675216834
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that `pytest-django` also relies on django. That package also relies on `django-configurations` which also relies on `django`... etc.

What is the best way to override all mentions of django in the closure to be set to `django_1_11`?
