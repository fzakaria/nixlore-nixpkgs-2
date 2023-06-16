From: "AngryAnt" <AngryAnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-tkinter-loop: init at 0.8.1
Date: Fri, 16 Jun 2023 07:06:01 +0000
Message-ID: <235802.rc1231864049@nixpkgs.nixlore.dev>
In-Reply-To: <235802.rc1231842423@nixpkgs.nixlore.dev>
References: <235802@nixpkgs.nixlore.dev> <235802.rc1231842423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235802#discussion_r1231864049
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/async-tkinter-loop/default.nix b/pkgs/development/python-modules/async-tkinter-loop/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  pythonRemoveDeps = [
> +    "asyncio"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Implementation of asynchronous mainloop for tkinter, the use of which allows using async handler functions";

I have been defaulting to using whatever the projects fill in on their github and similar. Should that not be preferable?
