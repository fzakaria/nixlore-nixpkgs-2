From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Intellij overhaul
Date: Fri, 20 Oct 2023 18:18:05 +0000
Message-ID: <259373.c1773192323@nixpkgs.nixlore.dev>
In-Reply-To: <259373@nixpkgs.nixlore.dev>
References: <259373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259373#issuecomment-1773192323
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it run?

Yes.

>  are any the binaries in there built for x86?

Only for some plugins: 

```
skipping /nix/store/hrj83zrbsg7lfi26jl82hks7lxcfnpy7-idea-community-2023.2.3/idea-community/plugins/android/resources/native/linux/libimage_converter.so because its architecture (x64) differs from target (AArch64)
skipping /nix/store/hrj83zrbsg7lfi26jl82hks7lxcfnpy7-idea-community-2023.2.3/idea-community/plugins/cwm-plugin/quiche-native/linux-x86-64/libquiche.so because its architecture (x64) differs from target (AArch64)
skipping /nix/store/hrj83zrbsg7lfi26jl82hks7lxcfnpy7-idea-community-2023.2.3/idea-community/plugins/webp/lib/libwebp/linux/libwebp_jni64.so because its architecture (x64) differs from target (AArch64)
skipping /nix/store/hrj83zrbsg7lfi26jl82hks7lxcfnpy7-idea-community-2023.2.3/idea-community/plugins/webp/lib/libwebp/linux/libwebp_jni.so because its architecture (x86) differs from target (AArch64)
```
