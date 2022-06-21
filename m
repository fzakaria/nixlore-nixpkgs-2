From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mattermost: Refactoring and upgrades
Date: Tue, 21 Jun 2022 15:53:31 +0000
Message-ID: <178389.rc902794071@nixpkgs.nixlore.dev>
In-Reply-To: <178389.patch.627579b71a42@nixpkgs.nixlore.dev>
References: <178389@nixpkgs.nixlore.dev> <178389.patch.627579b71a42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178389#discussion_r902794071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
> @@ -1,101 +1,55 @@
> [...]
> -    '';
> +  meta = with lib; {
> +    description = "Mattermost is an open source platform for secure collaboration across the entire software development lifecycle";
> +    homepage = "https://www.mattermost.org";
> +    license = with licenses; [ agpl3 asl20 ];
> +    sourceProvenance = with sourceTypes; [
> +      fromSource
> +      binaryNativeCode # webapp

@Artturin isn't this just for jar files?
