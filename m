From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zynaddsubfx: use zyn-fusion as default gui module
Date: Sat, 26 Sep 2020 12:54:22 +0000
Message-ID: <91674.c699491963@nixpkgs.nixlore.dev>
In-Reply-To: <91674@nixpkgs.nixlore.dev>
References: <91674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91674#issuecomment-699491963
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ardour doesn't use the standalone binary, it just goes straight to the LV2 plugin. The LD_LIBRARY_PATH setup is only in the standalone binary.

> I've tried patching the Zyn*.so object files in lib/vst using patchelf, but they're actually all statically linked

Are you sure about that? I ran `file` on the VST object files in my install and it reported them as dynamically linked.
