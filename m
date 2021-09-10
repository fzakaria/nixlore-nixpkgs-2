From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] senv: 0.5.0 -> 0.7.0
Date: Fri, 10 Sep 2021 13:54:09 +0000
Message-ID: <135282.rc706201604@nixpkgs.nixlore.dev>
In-Reply-To: <135282.patch.ce6ef94b4c61@nixpkgs.nixlore.dev>
References: <135282@nixpkgs.nixlore.dev> <135282.patch.ce6ef94b4c61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135282#discussion_r706201604
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/senv/default.nix b/pkgs/applications/misc/senv/default.nix
> @@ -2,16 +2,16 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "014422sdks2xlpsgvynwibz25jg1fj5s8dcf8b1j6djgq5glhfaf";
> +    sha256 = "sha256-TjlIX8FPNiPDQo41pIt04cki/orc+v30pV3o2bQQhAQ=";
>    };
>  
> -  vendorSha256 = "05n55yf75r7i9kl56kw9x6hgmyf5bva5dzp9ni2ws0lb1389grfc";
> +  vendorSha256 = "sha256-zOWX0AiLAs1FtOn+VtRexfn6oOmJT1PoTPHkcpwvxRY=";

```
$ nix to-sri --type sha256 05n55yf75r7i9kl56kw9x6hgmyf5bva5dzp9ni2ws0lb1389grfc
sha256-zOWX0AiLAs1FtOn+VtRexfn6oOmJT1PoTPHkcpwvxRY=
```
