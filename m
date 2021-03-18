From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Thu, 18 Mar 2021 11:54:29 +0000
Message-ID: <108414.rc596799272@nixpkgs.nixlore.dev>
In-Reply-To: <108414.rc596407412@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.rc596407412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r596799272
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
> @@ -0,0 +1,245 @@
> [...]
> +            out.write("\n")
> +        out.write("]\n")
> +
> +    with open("extensions.json", "r") as out:
> +        # Check that the generated file actually is valid JSON, just to be sure
> +        json.load(out)
> +
> +    logging.info(

I am not talking about storing any more information in the file.
I just suggest printing a warning, when the file changes. That’s just about the ergonomics of using this script though and you are welcome to look for changes manually using git.
