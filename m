From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Yggdrasil manual section
Date: Tue, 09 Jun 2020 16:47:07 +0000
Message-ID: <89209.rc437574274@nixpkgs.nixlore.dev>
In-Reply-To: <89209.rc436742138@nixpkgs.nixlore.dev>
References: <89209@nixpkgs.nixlore.dev> <89209.rc436742138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89209#discussion_r437574274
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.xml b/nixos/modules/services/networking/yggdrasil.xml
> @@ -0,0 +1,167 @@
> [...]
> +      <title>Persistent node with prefix</title>
> +      <para>
> +A node with a fixed address that announces a prefix:
> +<programlisting>
> +let
> +  address = "210:5217:69c0:9afc:1b95:b9f:8718:c3d2";
> +  prefix = "310:5217:69c0:9afc";
> +  # taken from the output of "yggdrasilctl getself".

I made a note about `persistentKeys` above in the first example so the second doesn't get too heavy. Still not much about using yggdrasilctl.
