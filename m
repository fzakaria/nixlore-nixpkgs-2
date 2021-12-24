From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ace: 7.0.3 -> 7.0.5
Date: Fri, 24 Dec 2021 06:56:15 +0000
Message-ID: <150371.c1000686910@nixpkgs.nixlore.dev>
In-Reply-To: <150371@nixpkgs.nixlore.dev>
References: <150371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150371#issuecomment-1000686910
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
USER VISIBLE CHANGES BETWEEN ACE-7.0.4 and ACE-7.0.5
====================================================

. Initial not tested support for Visual Studio 2022

. Fixed compile errors when using Visual Studio 2019 with C++17
  or C++20 support enabled

. Various cleanup and using more C++11 features

USER VISIBLE CHANGES BETWEEN ACE-7.0.3 and ACE-7.0.4
====================================================

. Add support for Embarcadero C++ Builder 11.0 Alexandria using
  the bcc32c compiler

. Allow ACE_Module and ACE_SOCK_Dgram_Mcast to be sub-classed

. Add ACE_SWAP_LONG_LONG byte swap macro for ACE_UINT64

. Improved ACE_Atomic implementation for g++

. Various cleanup and using more C++11 features
```

Change log and build result looks good to me, ping me to revert if this break something.
