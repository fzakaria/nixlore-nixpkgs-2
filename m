From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: Enable official branding by default
Date: Sat, 08 Aug 2020 10:50:15 +0000
Message-ID: <94880.rc467452835@nixpkgs.nixlore.dev>
In-Reply-To: <94880.patch.1407bada0284@nixpkgs.nixlore.dev>
References: <94880@nixpkgs.nixlore.dev> <94880.patch.1407bada0284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94880#discussion_r467452835
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
> @@ -60,25 +60,29 @@
> [...]
> +# have permission to use the official branding.
> +#
> +# For purposes of documentation the statement of @sylvestre:
> +# > As the person who did part of the work described in the LWN article
> +# > and release manager working for Mozilla, I can confirm the statement
> +# > that I made in
> +# > https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=815006
> +enableOfficialBranding ? true

```suggestion
, enableOfficialBranding ? true
```
