From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyripper: 0.6.2 -> 0.8.0rc3
Date: Sun, 27 Feb 2022 19:38:42 +0000
Message-ID: <161591.rc815482444@nixpkgs.nixlore.dev>
In-Reply-To: <161591.patch.8032f355a0dd@nixpkgs.nixlore.dev>
References: <161591@nixpkgs.nixlore.dev> <161591.patch.8032f355a0dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161591#discussion_r815482444
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rubyripper/default.nix b/pkgs/applications/audio/rubyripper/default.nix
> @@ -1,26 +1,37 @@
> [...]
>    '';
>  
> -  meta = with lib; {
> +  meta = {
>      description = "High quality CD audio ripper";
> -    platforms = platforms.linux;
> -    license = licenses.gpl3;
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```
according to upstream sources.
Just `gpl3` is a deprecated identifier.
