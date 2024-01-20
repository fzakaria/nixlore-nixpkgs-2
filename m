From: "maxdiebold" <maxdiebold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcscd's nixos module by default returns policykit auth errors
Date: Sat, 20 Jan 2024 01:15:29 +0000
Message-ID: <121121.c1901545187@nixpkgs.nixlore.dev>
In-Reply-To: <121121@nixpkgs.nixlore.dev>
References: <121121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121121#issuecomment-1901545187
X-GitHub-Login: maxdiebold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This solution worked for me previously, but after a recent update I'm getting the same errors stated initially:
```
00000000 auth.c:119:IsClientAuthorized() Error in authorization: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: Action org.debian.pcsc-lite.access_pcsc is not registered
00000032 auth.c:137:IsClientAuthorized() Process 2625 (user: 1000) is NOT authorized for action: access_pcsc
```
With and without the polkit rule, and `pcsclite` has remained added to my `systemPackages`.
