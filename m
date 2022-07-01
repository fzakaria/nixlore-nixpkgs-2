From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: 2.2.5 -> 2.2.6
Date: Fri, 01 Jul 2022 18:08:16 +0000
Message-ID: <179820.rc912162188@nixpkgs.nixlore.dev>
In-Reply-To: <179820.patch.b35a0fcd8985@nixpkgs.nixlore.dev>
References: <179820@nixpkgs.nixlore.dev> <179820.patch.b35a0fcd8985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179820#discussion_r912162188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mutt/default.nix b/pkgs/applications/networking/mailreaders/mutt/default.nix
> @@ -14,6 +14,7 @@
>  , imapSupport  ? true
>  , withSidebar  ? true
>  , gssSupport   ? true
> +, writeScript
>  }:
>  
>  assert headerCache  -> gdbm       != null;

We should drop the asserts.
