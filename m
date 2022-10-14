From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnnoise-plugin: 0.91 -> 1.03
Date: Fri, 14 Oct 2022 12:47:33 +0000
Message-ID: <195715.c1278963628@nixpkgs.nixlore.dev>
In-Reply-To: <195715@nixpkgs.nixlore.dev>
References: <195715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195715#issuecomment-1278963628
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: attribute 'simd' missing
```

I am not darwin maintainer but I guess while there is `darwin.apple_sdk_11_0.libs.simd`, there is no `darwin.apple_sdk_10_12.libs.simd` and apple_sdk_10_12 is the default on x86_64-darwin
