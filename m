From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadd-notification-center: init at 1.7.2
Date: Thu, 28 May 2020 18:08:28 +0000
Message-ID: <89118.rc432026188@nixpkgs.nixlore.dev>
In-Reply-To: <89118@nixpkgs.nixlore.dev>
References: <89118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89118#discussion_r432026188
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/linux-notification-center/default.nix b/pkgs/applications/misc/linux-notification-center/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +in 
> +stdenv.mkDerivation rec {
> +
> +  pname = "linux_notification_center";
> +  version = "1.7.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/phuhl/linux_notification_center/releases/download/1.7.2/deadd-notification-center";

```suggestion   
    url = "https://github.com/phuhl/linux_notification_center/releases/download/${version}/deadd-notification-center";
```
