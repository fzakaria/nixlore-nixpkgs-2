From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk: init at 1.10
Date: Wed, 09 Mar 2022 09:01:22 +0000
Message-ID: <161522.rc822424432@nixpkgs.nixlore.dev>
In-Reply-To: <161522.rc821671079@nixpkgs.nixlore.dev>
References: <161522@nixpkgs.nixlore.dev> <161522.rc821671079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161522#discussion_r822424432
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dxvk/darwin-dxvk-compat.patch b/pkgs/misc/dxvk/darwin-dxvk-compat.patch
> @@ -0,0 +1,35 @@
> +Source: https://github.com/marzent/dxvk/commit/65247afe2de5dd6b555b8fdd46dddcdc6325e1d6

The problem is that if someone tried to bump DXVK on Linux, they wouldn't know what to do with the patch.

If we had two separate sources, each platform could be updated independently.
