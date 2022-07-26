From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhwy: 0.15.0 -> 0.17.0
Date: Tue, 26 Jul 2022 23:37:17 +0000
Message-ID: <182883.c1196098848@nixpkgs.nixlore.dev>
In-Reply-To: <182883@nixpkgs.nixlore.dev>
References: <182883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182883#issuecomment-1196098848
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, similar for nixos x86_64:

```
In file included from /build/source/lib/jxl/dct-inl.h:21,
                 from /build/source/lib/jxl/dec_transforms-inl.h:19,
                 from /build/source/lib/jxl/dec_transforms_testonly.cc:14:
/build/source/lib/jxl/transpose-inl.h:153:38: error: 'InterleaveUpper' was not declared in this scope
  153 |       const auto r3 = InterleaveUpper(q2, q3);
      |                       ~~~~~~~~~~~~~~~^~~~~~~~
```
