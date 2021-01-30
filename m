From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesurvey: mark as insecure
Date: Sat, 30 Jan 2021 09:55:44 +0000
Message-ID: <111218.rc567225469@nixpkgs.nixlore.dev>
In-Reply-To: <111218.rc567224853@nixpkgs.nixlore.dev>
References: <111218@nixpkgs.nixlore.dev> <111218.rc567224853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111218#discussion_r567225469
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/limesurvey/default.nix b/pkgs/servers/limesurvey/default.nix
> @@ -37,5 +37,9 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.limesurvey.org";
>      maintainers = with maintainers; [offline];
>      platforms = with platforms; unix;
> +    knownVulnerabilities = [
> +      "CVE-2020-11455"
> +      "CVE-2020-11456"

I think it was a topic in the last update issue that it is not really visible if it is vulnerable and we would have to ask the projects maintainers.
