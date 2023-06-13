From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-builder: use port 31022 by default
Date: Tue, 13 Jun 2023 23:28:15 +0000
Message-ID: <236389.rc1228802084@nixpkgs.nixlore.dev>
In-Reply-To: <236389.rc1223932963@nixpkgs.nixlore.dev>
References: <236389@nixpkgs.nixlore.dev> <236389.rc1223932963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236389#discussion_r1228802084
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -234,6 +234,10 @@ in
>        # This ensures that anything built on the guest isn't lost when the guest is
>        # restarted.
>        writableStoreUseTmpfs = false;
> +
> +      # Pass certificates from host to the guest otherwise we run into a bootstrapping
> +      # problem when we need custom CA certificates.

Updated the comment :+1:
