From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add Gaupol application
Date: Thu, 04 May 2023 14:01:30 +0000
Message-ID: <229802.rc1185066605@nixpkgs.nixlore.dev>
In-Reply-To: <229802.patch.ffb6b6078e80@nixpkgs.nixlore.dev>
References: <229802@nixpkgs.nixlore.dev> <229802.patch.ffb6b6078e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229802#discussion_r1185066605
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gaupol/default.nix b/pkgs/applications/video/gaupol/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/otsaloma/gaupol";
> +    description = "Editor for text-based subtitle files";
> +    maintainers = with maintainers; [];
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;

```suggestion
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [];
    platforms = platforms.linux;
```
