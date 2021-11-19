From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchPypi -> fetchFromPyPI
Date: Fri, 19 Nov 2021 04:00:07 +0000
Message-ID: <146564.rc752846915@nixpkgs.nixlore.dev>
In-Reply-To: <146564.patch.f2eda86cdac6@nixpkgs.nixlore.dev>
References: <146564@nixpkgs.nixlore.dev> <146564.patch.f2eda86cdac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146564#discussion_r752846915
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py b/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
> @@ -232,6 +232,7 @@ def get_prefix(string):
>  
>  FETCHERS = {
>      'fetchFromGitHub'   :   _get_latest_version_github,
> +    'fetchFromPyPI'         :   _get_latest_version_pypi,

alignment looked off from the github ui
```suggestion
    'fetchFromGitHub'   :   _get_latest_version_github,
    'fetchFromPyPI'     :   _get_latest_version_pypi,
```
