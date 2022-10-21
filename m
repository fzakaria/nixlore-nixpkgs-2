From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.django-debug-toolbar: 3.5 -> 3.7
Date: Fri, 21 Oct 2022 17:23:51 +0000
Message-ID: <190415.r1151314501@nixpkgs.nixlore.dev>
In-Reply-To: <190415@nixpkgs.nixlore.dev>
References: <190415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190415#pullrequestreview-1151314501
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
python3.10-django-debug-toolbar> adding license file 'LICENSE'
python3.10-django-debug-toolbar> writing manifest file 'django_debug_toolbar.egg-info/SOURCES.txt'
python3.10-django-debug-toolbar> /nix/store/pvj5zdmjn9x150p9knf192k4jqzb9jcy-python3.10-setuptools-65.3.0/lib/python3.10/site-packages/setuptools/command/build_py.py:202: SetuptoolsDeprecationWarning:     Installing 'debug_toolbar.locale.ca.LC_MESSAGES' as data is deprecated, please list it in `packages`.
python3.10-django-debug-toolbar>     !!
python3.10-django-debug-toolbar>     ############################
python3.10-django-debug-toolbar>     # Package would be ignored #
python3.10-django-debug-toolbar>     ############################
python3.10-django-debug-toolbar>     Python recognizes 'debug_toolbar.locale.ca.LC_MESSAGES' as an importable package,
python3.10-django-debug-toolbar>     but it is not listed in the `packages` configuration of setuptools.
python3.10-django-debug-toolbar>     'debug_toolbar.locale.ca.LC_MESSAGES' has been automatically added to the distribution only
python3.10-django-debug-toolbar>     because it may contain data files, but this behavior is likely to change
python3.10-django-debug-toolbar>     in future versions of setuptools (and therefore is considered deprecated).
python3.10-django-debug-toolbar>     Please make sure that 'debug_toolbar.locale.ca.LC_MESSAGES' is included as a package by using
python3.10-django-debug-toolbar>     the `packages` configuration field or the proper discovery methods
python3.10-django-debug-toolbar>     (for example by using `find_namespace_packages(...)`/`find_namespace:`
python3.10-django-debug-toolbar>     instead of `find_packages(...)`/`find:`).
python3.10-django-debug-toolbar>     You can read more about "package discovery" and "data files" on setuptools
python3.10-django-debug-toolbar>     documentation page.
python3.10-django-debug-toolbar> !!
python3.10-django-debug-toolbar>   check.warn(importable)

```

looks like an upstream issue https://discuss.python.org/t/how-to-package-translation-files-po-mo-in-a-future-proof-way/20096

anyway it also built for me so looks good to me

Reviewed-by: yuuyins <yuuyins@users.noreply.github.com>
