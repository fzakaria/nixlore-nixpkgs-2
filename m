From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: simplify and document wifi setup
Date: Sun, 15 Aug 2021 08:17:35 +0000
Message-ID: <134030.rc689050954@nixpkgs.nixlore.dev>
In-Reply-To: <134030.rc688991078@nixpkgs.nixlore.dev>
References: <134030@nixpkgs.nixlore.dev> <134030.rc688991078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134030#discussion_r689050954
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -69,9 +69,42 @@
>     </para>
> 
>     <para>
> -    To manually configure the wifi on the minimal installer, run
> -    <command>wpa_supplicant -B -i interface -c &lt;(wpa_passphrase 'SSID'
> -    'key')</command>.
> +    To configure the wifi on the minimal installer, first start wpa_supplicant

I opted for updating the paragraph above, which is about the graphical installed.
