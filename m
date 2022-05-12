From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aravis: 0.6.4 -> 0.8.21, add myself as maintainer
Date: Thu, 12 May 2022 15:29:32 +0000
Message-ID: <172408.rc871528835@nixpkgs.nixlore.dev>
In-Reply-To: <172408.rc869880002@nixpkgs.nixlore.dev>
References: <172408@nixpkgs.nixlore.dev> <172408.rc869880002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172408#discussion_r871528835
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aravis/default.nix b/pkgs/development/libraries/aravis/default.nix
> @@ -1,85 +1,77 @@
> [...]
> -    };
> -  }
> +  meta = {
> +    description = "Library for video acquisition using GenICam cameras";
> +    longDescription = ''
> +      Implements the gigabit ethernet and USB3 protocols used by industrial cameras.
> +    '';
> +    homepage = "https://aravisproject.github.io/docs/aravis-0.8";

Turns out the root URL refers to a mostly blank page with no useful links or information. This is the best link that's not the Github repository page.
