From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Staging next gnome python
Date: Mon, 31 Jan 2022 13:23:14 +0000
Message-ID: <157516.rc795664418@nixpkgs.nixlore.dev>
In-Reply-To: <157516.rc795633471@nixpkgs.nixlore.dev>
References: <157516@nixpkgs.nixlore.dev> <157516.rc795633471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157516#discussion_r795664418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/statmake/default.nix b/pkgs/development/python-modules/statmake/default.nix
> @@ -24,6 +24,13 @@ buildPythonPackage rec {
>      sha256 = "OXhoQAD4LEh80iRUZE2z8sCtWJDv/bSo0bwHbOOPVE0=";
>    };
>  
> +  postPatch = ''

Seeing that post for the first time. So far everything I have seen is ordered in the order how it is run, not some higher, middle lower level ordering which is very abstract. I can drop this again and we move this discussion to another time.
