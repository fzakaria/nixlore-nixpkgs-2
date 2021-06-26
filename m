From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 23:40:22 +0000
Message-ID: <126531.rc659238376@nixpkgs.nixlore.dev>
In-Reply-To: <126531.rc651371866@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.rc651371866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659238376
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
> @@ -0,0 +1,235 @@
> [...]
> +      description = "The Hostname under which the frontend is running.";
> +    };
> +    extraConfig = mkOption {
> +      type = types.attrs;
> +      default = {};
> +      description = "Extra config that fill directly be passed into the Vikunja config.";
> +    };
> +    config = {

Should I add `passthru.tests = nixosTests.vikunja` to the vikunja-api or vikunja-frontend package or both? The NixOS test mostly tests the api but also a bit of the frontend.

And also: What does that even do?
