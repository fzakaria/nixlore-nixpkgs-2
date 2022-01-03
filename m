From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: init at 0.0.2
Date: Mon, 03 Jan 2022 15:19:34 +0000
Message-ID: <153333.rc777538453@nixpkgs.nixlore.dev>
In-Reply-To: <153333.rc777504783@nixpkgs.nixlore.dev>
References: <153333@nixpkgs.nixlore.dev> <153333.rc777504783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153333#discussion_r777538453
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/appflowy/default.nix b/pkgs/applications/office/appflowy/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mkdir -p $out/share/applications/
> +    mkdir -p $out/bin/
> +
> +    # Copy archive contents to the outpout directory
> +    cp -r ./* $out/opt/
> +
> +    # Create the desktop file
> +    echo -e "[Desktop Entry] \nName=AppFlowy \nComment=An Open Source Alternative to Notion \nIcon=$out/opt/flowy_logo.svg \nExec=$out/bin/appflowy \nCategories=Office \nType=Application \nTerminal=false" > $out/share/applications/appflowy.desktop

I applied your change, but the `.desktop` file doesn't seem to work when I try to launch it through my file explorer. 
Is it normal ?
