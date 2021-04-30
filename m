From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] backblaze-b2: 2.1.0 -> 2.4.0
Date: Fri, 30 Apr 2021 13:19:55 +0000
Message-ID: <121250.rc623871360@nixpkgs.nixlore.dev>
In-Reply-To: <121250.rc623795279@nixpkgs.nixlore.dev>
References: <121250@nixpkgs.nixlore.dev> <121250.rc623795279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121250#discussion_r623871360
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
> @@ -1,21 +1,22 @@
> [...]
> -  propagatedBuildInputs = with python3Packages; [
> +  propagatedBuildInputs = (with python3Packages; [
>      b2sdk
>      class-registry
>      phx-class-registry
>      setuptools
> +  ]) ++ [
> +    setuptools_scm

I am sorry, too many amends…

Shall be fixed now for real
