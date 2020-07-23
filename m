From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_drone:_1.6.5_=E2=86=92_1.9.0?=
Date: Thu, 23 Jul 2020 19:19:10 +0000
Message-ID: <93681.rc459673552@nixpkgs.nixlore.dev>
In-Reply-To: <93681.rc459241605@nixpkgs.nixlore.dev>
References: <93681@nixpkgs.nixlore.dev> <93681.rc459241605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93681#discussion_r459673552
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/drone/default.nix b/pkgs/development/tools/continuous-integration/drone/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildGoModule rec {
>    name = "drone.io-${version}";
> -  version = "1.6.5";
> +  version = "1.9.0";

It should be 
```diff
-  vendorSha256 = "1dvf8vz3jr9smki3jql0kvd8z8rwdq93y7blbr2yjjfsdvx6lxl1";
+  vendorSha256 = "0idf11sr417lxcjryplgb87affr6lgzxazzlyvk0y40hp8zbhwsx";

   src = fetchFromGitHub {
     owner = "drone";
     repo = "drone";
     rev = "v${version}";
-    sha256 = "05cgd72qyss836fby0adhrm5p8g7639psk2yslhg6pmz0cqfbq9m";
+    sha256 = "1lsyd245fr1f74rpccvvw41h5g75b79afrb8g589bj13ggjav0xy";
   };
```
