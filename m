From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: 3.68.4 -> 3.79
Date: Sat, 11 Jun 2022 09:50:38 +0000
Message-ID: <176794.c1152891186@nixpkgs.nixlore.dev>
In-Reply-To: <176794@nixpkgs.nixlore.dev>
References: <176794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176794#issuecomment-1152891186
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`firefox-esr` build now [fails](https://hydra.nixos.org/build/180178761) with messages like
```
/build/firefox-91.10.0/security/certverifier/OCSPVerificationTrustDomain.cpp:63:11: error: unknown type name 'SignedDigest'
```
EDIT: this will most likely extend to anything based on it, notably `thunderbird` [fails](https://hydra.nixos.org/build/180134384).
