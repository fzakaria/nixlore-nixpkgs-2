From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron No GSettings schemas are installed on the system
Date: Thu, 05 Oct 2023 10:05:46 +0000
Message-ID: <258560.c1748535399@nixpkgs.nixlore.dev>
In-Reply-To: <258560@nixpkgs.nixlore.dev>
References: <258560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258560#issuecomment-1748535399
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It already was using that (see `pkgs/development/tools/electron/wrapper.nix`), but the hook did not work properly and additional buildInputs were missing.
