From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensmtpd: support cross compile
Date: Tue, 26 Apr 2022 13:24:29 +0000
Message-ID: <170379.rc858709891@nixpkgs.nixlore.dev>
In-Reply-To: <170379.patch.118484bc18ae@nixpkgs.nixlore.dev>
References: <170379@nixpkgs.nixlore.dev> <170379.patch.118484bc18ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170379#discussion_r858709891
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/opensmtpd/default.nix b/pkgs/servers/mail/opensmtpd/default.nix
> @@ -16,6 +16,7 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./proc_path.diff # TODO: upstream to OpenSMTPD, see https://github.com/NixOS/nixpkgs/issues/54045
> +    ./cross_fix.diff

```suggestion
    ./cross_fix.diff # TODO: remove when https://github.com/OpenSMTPD/OpenSMTPD/pull/1177 will have made it into a release
```
