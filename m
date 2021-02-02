From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: 6.0.1 -> 6.1.0
Date: Tue, 02 Feb 2021 07:49:24 +0000
Message-ID: <111622.rc568385754@nixpkgs.nixlore.dev>
In-Reply-To: <111622.patch.25b397e27c34@nixpkgs.nixlore.dev>
References: <111622@nixpkgs.nixlore.dev> <111622.patch.25b397e27c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111622#discussion_r568385754
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/anydesk/default.nix b/pkgs/applications/networking/remote/anydesk/default.nix
> @@ -5,7 +5,7 @@
>  
>  let
>    sha256 = {
> -    x86_64-linux = "19751ygq1ng79aniqx91qawc0cw07cwdjdjd88azc9ww6z6nv0mp";
> +    x86_64-linux = "1qbq6r0yanjappsi8yglw8r54bwf32bjb2i63awmr6pk5kmhhy3r";
>      i386-linux   = "0dwc7v4p1dz51444zwn0kds23yi87r4h2d3isfj9xwkn90pxb7in";

6.1.0 has dropped support for 32Bit. Could you remove it here too?
