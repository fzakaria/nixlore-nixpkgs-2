From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update-python-libraries: add github fetcher
Date: Tue, 06 Oct 2020 07:47:38 +0000
Message-ID: <99635.rc500071723@nixpkgs.nixlore.dev>
In-Reply-To: <99635.rc500066099@nixpkgs.nixlore.dev>
References: <99635@nixpkgs.nixlore.dev> <99635.rc500066099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99635#discussion_r500071723
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py b/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
> @@ -34,6 +33,8 @@
>  
>  GIT = "git"
>  
> +NIXPGS_ROOT = str(pathlib.Path(__file__).absolute().parents[5])

oh, I forgot the second K :)
