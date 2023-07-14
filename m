From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tango: init at 1.1.0
Date: Fri, 14 Jul 2023 12:48:39 +0000
Message-ID: <242908.rc1263697983@nixpkgs.nixlore.dev>
In-Reply-To: <242908.rc1263426346@nixpkgs.nixlore.dev>
References: <242908@nixpkgs.nixlore.dev> <242908.rc1263426346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242908#discussion_r1263697983
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tango/default.nix b/pkgs/applications/misc/tango/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "masakichi";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-e/M2iRm/UwfnRVnMo1PmQTkz4IGTxnsCXNSSUkhsiHk=";
> +  };
> +
> +  vendorSha256 = "sha256-83nKtiEy1na1HgAQcbTEfl+0vGg6BkCLBK1REN9fP+k=";

Fixed
