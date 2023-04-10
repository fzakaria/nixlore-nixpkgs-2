From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] seafile-client: 8.0.7 -> 9.0.2
Date: Mon, 10 Apr 2023 16:00:16 +0000
Message-ID: <223575.rc1161846713@nixpkgs.nixlore.dev>
In-Reply-To: <223575.patch.a28d962e11d3@nixpkgs.nixlore.dev>
References: <223575@nixpkgs.nixlore.dev> <223575.patch.a28d962e11d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223575#discussion_r1161846713
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seafile-client/default.nix b/pkgs/applications/networking/seafile-client/default.nix
> @@ -1,23 +1,42 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "haiwen";
>      repo = "seafile-client";
> -    # Tag v8.0.7 used to point to this commit, but was re-tagged later to a state
> -    # that fails to link properly
> -    rev = "8b96abf64e6aa19e3beeff6b322bcd6d28120bdd";
> -    sha256 = "00wfr7dvbyl7pg1xgssgz8a94c7c4n5r9266lhy9qcbz456hdcgj";
> +    rev = "v${version}";

Let's hope they do not retag
