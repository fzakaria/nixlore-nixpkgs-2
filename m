From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winbox: init at 3.31
Date: Wed, 20 Oct 2021 22:59:06 +0000
Message-ID: <141868.rc733204406@nixpkgs.nixlore.dev>
In-Reply-To: <141868.patch.0f050987999f@nixpkgs.nixlore.dev>
References: <141868@nixpkgs.nixlore.dev> <141868.patch.0f050987999f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141868#discussion_r733204406
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/winbox/default.nix b/pkgs/tools/admin/winbox/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  version = "3.31";
> +  name = "${pname}-${version}";
> +
> +  executable = fetchurl (if use64 then {
> +    url = "http://download.mikrotik.com/winbox/${version}/${pname}64.exe";
> +    sha256 = "sha256-aE6RZ2bCYahxH5QWxBH4CJOjW9dbzibx8zQ4Z5652V4=";
> +  } else {
> +    url = "http://download.mikrotik.com/winbox/${version}/${pname}.exe";

Same.
