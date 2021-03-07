From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: resolved don't use default dns server
Date: Sun, 07 Mar 2021 20:03:55 +0000
Message-ID: <114118.c792343110@nixpkgs.nixlore.dev>
In-Reply-To: <114118@nixpkgs.nixlore.dev>
References: <114118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114118#issuecomment-792343110
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This (https://github.com/NixOS/nixpkgs/issues/63754#issuecomment-570799499) does not fix it:

```
{ # ...
  networking.resolvconf.dnsExtensionMechanism = false;
}
```
