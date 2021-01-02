From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catboost: init at 0.24.4
Date: Sat, 02 Jan 2021 03:06:50 +0000
Message-ID: <108186.rc550836002@nixpkgs.nixlore.dev>
In-Reply-To: <108186@nixpkgs.nixlore.dev>
References: <108186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108186#discussion_r550836002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catboost/format.patch b/pkgs/development/python-modules/catboost/format.patch
> @@ -0,0 +1,15 @@
> +Don't use variable format string, which triggers -Wformat-security.

Can you create a upstream PR and use fetchpatch?
