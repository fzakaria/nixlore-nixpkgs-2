From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vhd2vl: Fix executable name
Date: Sun, 01 Jan 2023 20:21:33 +0000
Message-ID: <177493.rc1059791673@nixpkgs.nixlore.dev>
In-Reply-To: <177493.rc1020583760@nixpkgs.nixlore.dev>
References: <177493@nixpkgs.nixlore.dev> <177493.rc1020583760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177493#discussion_r1059791673
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/vhd2vl/test.patch b/pkgs/applications/science/electronics/vhd2vl/test.patch
> @@ -1,35 +0,0 @@
> [...]
> ---- a/translated_examples/withselect.v    1970-01-01 00:00:01.000000000 +0000
> -+++ a/temp/verilog/withselect.v   2022-05-11 03:44:43.193604945 +0000
> -@@ -33,7 +33,7 @@
> -     endcase
> -   end
> -
> --  assign code1[1:0] = a[6:5] ^ ({a[4],b[6]});
> -+  assign code1[1:0] = a[6:5] ^ {a[4],b[6]};

This is now fixed upstream and the fix is merged in nixpkgs in #207707
