From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Sat, 23 Jul 2022 14:08:02 +0000
Message-ID: <181963.rc928127773@nixpkgs.nixlore.dev>
In-Reply-To: <181963.rc927588228@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.rc927588228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r928127773
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/ble.sh/default.nix b/pkgs/shells/bash/ble.sh/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    	      leaveDotGit = true;
> +    	    };
> +    	    doCheck = false;
> +    	  });
> +    	EOS
> +      return 1
> +    }
> +    SCRIPT

I remembered that I already updated it on d3e6b966deae0167bd4080ccc0a78854d7be0210.
This is the current description:

> You cannot update ble.sh to the latest version with Nix.
> The latest ble.sh from master branch can be installed by overriding nixpkgs like following.

When this description is shown, the current version of ble.sh is different from master branch, which means that ble.sh from nixpkgs is some commits behind. So the user is unable to update it using Nix.

How about this one? Still confusing?
