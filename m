From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix pkgsMusl.cargo via cargoSetupHook
Date: Sat, 29 Oct 2022 04:00:48 +0000
Message-ID: <198311.c1295720310@nixpkgs.nixlore.dev>
In-Reply-To: <198311@nixpkgs.nixlore.dev>
References: <198311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198311#issuecomment-1295720310
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are -Z flags allowed without RUSTC_BOOTSTRAP=1 ?

The way we set it, in `.cargo/config`, it works. I tested that `fd` builds, which does not have RUSTC_BOOTSTRAP=1.
