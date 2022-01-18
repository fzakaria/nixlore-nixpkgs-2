From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] archivy: 1.6.1 -> 1.7.1
Date: Tue, 18 Jan 2022 14:55:54 +0000
Message-ID: <155479.c1015492468@nixpkgs.nixlore.dev>
In-Reply-To: <155479@nixpkgs.nixlore.dev>
References: <155479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155479#issuecomment-1015492468
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 155479` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- archivy

Running the program fails with:
```
Traceback (most recent call last):
  File "/nix/store/3j4q4xk4zcsmcqwn6gz8411i0nf49x6k-archivy-1.6.2/bin/.archivy-wrapped", line 6, in <module>
    from archivy.cli import cli
  File "/nix/store/3j4q4xk4zcsmcqwn6gz8411i0nf49x6k-archivy-1.6.2/lib/python3.9/site-packages/archivy/__init__.py", line 108, in <module>
    from archivy import routes  # noqa:
  File "/nix/store/3j4q4xk4zcsmcqwn6gz8411i0nf49x6k-archivy-1.6.2/lib/python3.9/site-packages/archivy/routes.py", line 21, in <module>
    from archivy import data, app, forms
  File "/nix/store/3j4q4xk4zcsmcqwn6gz8411i0nf49x6k-archivy-1.6.2/lib/python3.9/site-packages/archivy/forms.py", line 11, in <module>
    from wtforms.fields.html5 import IntegerField
ModuleNotFoundError: No module named 'wtforms.fields.html5'
```
