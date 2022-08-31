From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/*: (maybe) finish description markdown conversion
Date: Wed, 31 Aug 2022 14:40:50 +0000
Message-ID: <188993.rc959673601@nixpkgs.nixlore.dev>
In-Reply-To: <188993.rc959597051@nixpkgs.nixlore.dev>
References: <188993@nixpkgs.nixlore.dev> <188993.rc959597051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188993#discussion_r959673601
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -160,9 +160,9 @@ in
>            Needs to be a 64 byte long string of hexadecimal
>            characters. You can generate one by running
> 
> -          <screen>
> -          <prompt>$ </prompt>openssl rand -hex 64 >/path/to/secret_key_base_file
> -          </screen>
> +          <programlisting>

at some point in the future that would be nice. until there's a decision on which markdown renderer to use that might be a bit premature though (and we always have to consider how to render stuff in manpages, for which we most likely won't get around writing a renderer from scratch)
