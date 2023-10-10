From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: deprecate vendorSha256 attribute
Date: Tue, 10 Oct 2023 12:33:37 +0000
Message-ID: <259999.rc1352374989@nixpkgs.nixlore.dev>
In-Reply-To: <259999.patch.0d8938a16c43@nixpkgs.nixlore.dev>
References: <259999@nixpkgs.nixlore.dev> <259999.patch.0d8938a16c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259999#discussion_r1352374989
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -20,7 +20,7 @@ In the following is an example expression using `buildGoModule`, the following a
>  
>    To obtain the actual hash, set `vendorHash = lib.fakeSha256;` and run the build ([more details here](#sec-source-hashes)).

```suggestion
  To obtain the actual hash, set `vendorHash = lib.fakeHash;` and run the build ([more details here](#sec-source-hashes)).
```
