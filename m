From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargoSetupHook: use environment flags instead of config file
Date: Mon, 24 Apr 2023 07:27:26 +0000
Message-ID: <220660.c1519530817@nixpkgs.nixlore.dev>
In-Reply-To: <220660@nixpkgs.nixlore.dev>
References: <220660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220660#issuecomment-1519530817
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something should definitely be changed to better support non-Cargo Rust build systems, and also the dependency / vendoring logic should be separated from the rest of the flags, however I think this is no longer the way to go. A rustc wrapper or rustc setup hook is unavoidable.

Also `pkgsMusl.firefox` no longer needs this since #221413
