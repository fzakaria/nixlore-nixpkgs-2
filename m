From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Sun, 24 Jul 2022 00:45:31 +0000
Message-ID: <181963.rc928179796@nixpkgs.nixlore.dev>
In-Reply-To: <181963.rc927588228@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.rc927588228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r928179796
X-GitHub-Login: akinomyoga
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

> I inserted version-recognition script so that it should return 6 if no update is needed. That's why the users won't see the message when they are using the latest.

Ah, OK! I see. You are right!
