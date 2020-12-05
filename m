From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snowmachine: init at 1.0.1
Date: Sat, 05 Dec 2020 20:21:59 +0000
Message-ID: <105895.c739402844@nixpkgs.nixlore.dev>
In-Reply-To: <105895@nixpkgs.nixlore.dev>
References: <105895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105895#issuecomment-739402844
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> +1 I added the LICENSE and the project is tested / works on MacOS as well if that matters (also works on windows). I'm not a license expert by any means, if there is a LICENSE you prefer thats better let me know. It was my understanding that BSD was the nicest/easiest to work with so I marked that as the one

That's great! License is definitely your choice.

The only issue I had was understanding which version of the BSD license. Thank you for clarifying and closing https://github.com/sontek/snowmachine/issues/11 😄

I just pushed `ac13939af3e159a2b5836fd33dd7231d4572602f2` to update the license to `bsd3`:
```diff
diff --git a/pkgs/applications/snowmachine/default.nix b/pkgs/applications/snowmachine/default.nix
index 878d1f494f3..d34f46d7d0d 100644
--- a/pkgs/applications/snowmachine/default.nix
+++ b/pkgs/applications/snowmachine/default.nix
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "A python script that will make your terminal snow";
     homepage = "http://github.com/sontek/snowmachine";
-    license = with licenses; [ unfree ];
+    license = with licenses; [ bsd3 ];
     maintainers = with maintainers; [ djanatyn ];
   };
 }
```
