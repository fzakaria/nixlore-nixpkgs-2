From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 4.2.3 -> 4.2.4
Date: Sat, 26 Feb 2022 16:47:54 +0000
Message-ID: <161895.rc815330676@nixpkgs.nixlore.dev>
In-Reply-To: <161895.patch.25489d962870@nixpkgs.nixlore.dev>
References: <161895@nixpkgs.nixlore.dev> <161895.patch.25489d962870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161895#discussion_r815330676
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/redmine/default.nix b/pkgs/applications/version-management/redmine/default.nix
> @@ -15,8 +15,10 @@ in
>      inherit version;
>  
>      src = fetchurl {
> -      url = "https://www.redmine.org/releases/${pname}-${version}.tar.gz";
> -      sha256 = "033slhr5kmz5b29v7n52336i0r7y4m9si748b22r85s2jpf37xkj";
> +      # https://www.redmine.org/news/134
> +      # > "These releases are not available yet on the releases page from a technical reason, we are sorry for this and we expected to have them uploaded next week. I'll post here an update after we have them uploaded."

This is where authors _signing_ their releases would be appreciated.
