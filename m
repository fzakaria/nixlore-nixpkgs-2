From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Support external bootloader backends (RFC-0125)
Date: Thu, 08 Dec 2022 21:30:27 +0000
Message-ID: <172237.rc1043843955@nixpkgs.nixlore.dev>
In-Reply-To: <172237.patch.11dfbee0a4a2@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev> <172237.patch.11dfbee0a4a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237#discussion_r1043843955
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/development/bootspec.chapter.xml b/nixos/doc/manual/from_md/development/bootspec.chapter.xml
> @@ -0,0 +1,73 @@
> [...]
> +    in order to standardize bootloader support and advanced boot
> +    workflows such as SecureBoot and potentially more.
> +  </para>
> +  <para>
> +    You can enable the creation of bootspec documents through
> +    <link xlink:href="options.html#opt-boot.bootspec.enable"><literal>boot.bootspec.enable = true</literal></link>,
> +    which will prompt a warning until
> +    <link xlink:href="https://github.com/NixOS/rfcs/125">RFC-0125</link>

```suggestion
    <link xlink:href="https://github.com/NixOS/rfcs/pull/125">RFC-0125</link>
```
