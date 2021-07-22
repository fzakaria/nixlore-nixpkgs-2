From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tdesktop: fix calls and voice chat and clean up tg_owt
Date: Thu, 22 Jul 2021 20:54:31 +0000
Message-ID: <130827.c885225986@nixpkgs.nixlore.dev>
In-Reply-To: <130827@nixpkgs.nixlore.dev>
References: <130827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130827#issuecomment-885225986
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are already paths scattered (and hard-coded) in three files. They may add another `dlopen` somewhere else at anytime.

libtgvoip is a legacy library, I don't think that would happen.

> I found in [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#setup-hook-autopatchelfhook) that there is a `runtimeDependencies` which would be added into RPATH by patchelf. Would it be better?
> (Not sure how it behaves on darwin)

It's a part of autoPatchElfHook, for prebuilt binaries.
