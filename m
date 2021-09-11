From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/mime: add config for associations between mimetypes and applications
Date: Sat, 11 Sep 2021 09:13:54 +0000
Message-ID: <120087.rc706587584@nixpkgs.nixlore.dev>
In-Reply-To: <120087.patch.ec2690c67f4f@nixpkgs.nixlore.dev>
References: <120087@nixpkgs.nixlore.dev> <120087.patch.ec2690c67f4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120087#discussion_r706587584
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -326,3 +326,5 @@ To be able to access the web UI this port needs to be opened in the firewall.
>  - `rofi` has been updated from '1.6.1' to '1.7.0', one important thing is the removal of the old xresources based configuration setup. Read more [in rofi's changelog](https://github.com/davatorium/rofi/blob/cb12e6fc058f4a0f4f/Changelog#L1).
>  
>  - ipfs now defaults to not listening on you local network. This setting was change as server providers won't accept port scanning on their private network. If you have several ipfs instances running on a network you own, feel free to change the setting `ipfs.localDiscovery = true;`. localDiscovery enables different instances to discover each other and share data.
> +
> +- Three new options, [xdg.mime.addedAssociations](options.html#opt-xdg.mime.addedAssociations), [xdg.mime.defaultApplications](options.html#opt-xdg.mime.defaultApplications), and [xdg.mime.removedAssociations](options.html#opt-xdg.mime.removedAssociations) have been added to the [xdg.mime](options.html#opt-xdg.mime.enable) module to allow the configuration of `/etc/xdg/mimeapps.list`.

Please remove `options.html` from the link to make the build system check consistency.
