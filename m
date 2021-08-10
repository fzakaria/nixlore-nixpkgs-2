From: "jpetrucciani" <jpetrucciani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossutil: init at 1.7.6
Date: Tue, 10 Aug 2021 22:12:01 +0000
Message-ID: <133413.rc686355658@nixpkgs.nixlore.dev>
In-Reply-To: <133413.rc686349971@nixpkgs.nixlore.dev>
References: <133413@nixpkgs.nixlore.dev> <133413.rc686349971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133413#discussion_r686355658
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ossutil/default.nix b/pkgs/tools/admin/ossutil/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  # don't run tests as they require secret access keys that only travis has
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/aliyun/ossutil";
> +    description =
> +      "A user friendly command line tool to access Alibaba Cloud OSS";

Ah hmm, `nixpkgs-fmt` didn't change it for me - but yeah that looks better!
