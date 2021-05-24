From: "enderger" <enderger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovide: Build against amdvlk
Date: Mon, 24 May 2021 00:03:10 +0000
Message-ID: <123262.c846647965@nixpkgs.nixlore.dev>
In-Reply-To: <123262@nixpkgs.nixlore.dev>
References: <123262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123262#issuecomment-846647965
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my Fedora system, I use the Intel drivers (though upon further analysis, Vulkan packages in general don't work well through Nix on it). On my NixOS box (whose error message is simply "could not create surface"), I use the `radv` drivers.
