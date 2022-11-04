From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-active-window-control: init at 1.1.0
Date: Fri, 04 Nov 2022 06:45:09 +0000
Message-ID: <198347.rc1013673436@nixpkgs.nixlore.dev>
In-Reply-To: <198347.patch.0e15afebae89@nixpkgs.nixlore.dev>
References: <198347@nixpkgs.nixlore.dev> <198347.patch.0e15afebae89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198347#discussion_r1013673436
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plasma-active-window-control/default.nix b/pkgs/applications/misc/plasma-active-window-control/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "1.1.0";
> +  pname = "plasma-active-window-control";
> +
> +  src = fetchFromGitLab {
> +    domain = "invent.kde.org";
> +    owner = "plasma";
> +    repo = pname;
> +    rev = "c36e51c0e3a809ab166b619f130dcf20c8d5f61c";

Do they not have versioned tags or something?
