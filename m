From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/*: (maybe) finish description markdown conversion
Date: Wed, 31 Aug 2022 13:41:03 +0000
Message-ID: <188993.rc959601995@nixpkgs.nixlore.dev>
In-Reply-To: <188993.patch.ef176dcf7e76@nixpkgs.nixlore.dev>
References: <188993@nixpkgs.nixlore.dev> <188993.patch.ef176dcf7e76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188993#discussion_r959601995
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nsd.nix b/nixos/modules/services/networking/nsd.nix
> @@ -215,22 +215,28 @@ let
> [...]
> -          <screen><![CDATA[
> -          Format: <ip> <key-name | NOKEY | BLOCKED>
> 
> -          <ip> either a plain IPv4/IPv6 address or range. Valid patters for ranges:
> -          * 10.0.0.0/24            # via subnet size
> -          * 10.0.0.0&255.255.255.0 # via subnet mask
> -          * 10.0.0.1-10.0.0.254    # via range
> +          Format: <literal>&lt;ip&gt; &lt;key-name | NOKEY | BLOCKED&gt;</literal>

This should be moved to `type` including a validation. (Or maybe the option should be changed over to structured data.) cc the module maintainer @hrdinka
