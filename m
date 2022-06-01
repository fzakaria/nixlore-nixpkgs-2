From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_soupault:_4.0.0_=E2=86=92_4.0.1?=
Date: Wed, 01 Jun 2022 10:29:42 +0000
Message-ID: <175494.rc886647138@nixpkgs.nixlore.dev>
In-Reply-To: <175494.rc886336772@nixpkgs.nixlore.dev>
References: <175494@nixpkgs.nixlore.dev> <175494.rc886336772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175494#discussion_r886647138
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
> @@ -16,7 +16,7 @@ ocamlPackages.buildDunePackage rec {
>      owner = "PataphysicalSociety";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-txNKAZMd3LReFoAtf6iaoDF+Ku3IUNDzBWUqGC2ePKw=";
> +    sha256 = "sha256-aFvnq+taLUFKYnO4SQT6TGH5lEDAHlMqNmtdLwFpkj4=";

Yes, I have this now

```console
$ git diff                                                              
diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
index 9954bf6f67b..ec5bcd6c3b3 100644
--- a/pkgs/tools/typesetting/soupault/default.nix
+++ b/pkgs/tools/typesetting/soupault/default.nix
@@ -14,7 +14,7 @@ ocamlPackages.buildDunePackage rec {
     owner = "PataphysicalSociety";
     repo = pname;
     rev = version;
-    sha256 = "sha256-aFvnq+taLUFKYnO4SQT6TGH5lEDAHlMqNmtdLwFpkj4=";
+    sha256 = "sha256-Ojsup/BgXsqhRUsU6JevvuLnMtVs2Kd5kTeDvVO5BOk=";
   };
```

---

I would have prefer that comment phrased as: "This isn't the hash I got. Can you double check that nothing has changed since you last built it?". "Is this hash correct?" seems almost rhetorical without signalling to me why you saw something as amiss.
