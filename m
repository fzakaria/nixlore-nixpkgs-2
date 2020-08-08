From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: Enable official branding by default
Date: Sat, 08 Aug 2020 10:50:06 +0000
Message-ID: <94880.rc467452831@nixpkgs.nixlore.dev>
In-Reply-To: <94880.patch.1407bada0284@nixpkgs.nixlore.dev>
References: <94880@nixpkgs.nixlore.dev> <94880.patch.1407bada0284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94880#discussion_r467452831
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
> @@ -60,25 +60,29 @@
> [...]
>  
> -, # If you want the resulting program to call itself "Thunderbird" instead
> -# of "Earlybird" or whatever, enable this option.  However, those
> -# binaries may not be distributed without permission from the
> -# Mozilla Foundation, see
> -# http://www.mozilla.org/foundation/trademarks/.
> -enableOfficialBranding ? false
> +, # As stated by Sylvestre Ledru (@sylvestre) on Nov 22, 2017 at

```suggestion
# As stated by Sylvestre Ledru (@sylvestre) on Nov 22, 2017 at
```
