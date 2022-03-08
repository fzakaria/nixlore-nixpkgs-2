From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk: init at 1.10
Date: Tue, 08 Mar 2022 13:50:49 +0000
Message-ID: <161522.rc821680982@nixpkgs.nixlore.dev>
In-Reply-To: <161522.rc821671693@nixpkgs.nixlore.dev>
References: <161522@nixpkgs.nixlore.dev> <161522.rc821671693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161522#discussion_r821680982
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dxvk/darwin-moltenvk-compat.patch b/pkgs/misc/dxvk/darwin-moltenvk-compat.patch
> @@ -0,0 +1,59 @@
> +Source: https://github.com/Gcenx/MoltenVK/commit/1f268bd45f6c928784d7cb90dedce382895f10ae

When I submitted MoltenVK to nixpkgs, I included a flag that would apply the patches, so you could have a patched or unpatched version as necessary. The feedback I got was to remove the patches and provide them elsewhere. It was suggested I do it as part of Wine, but doing it this way lets one use the DLLs with e.g., CrossOver.

It’s not perfect, but with DXVK seemed like the least bad place to do it.
