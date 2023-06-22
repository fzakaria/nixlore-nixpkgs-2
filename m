From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libguestfs-appliance: Add aarch64-linux to meta.platforms
Date: Thu, 22 Jun 2023 04:35:24 +0000
Message-ID: <239077.c1601997883@nixpkgs.nixlore.dev>
In-Reply-To: <239077@nixpkgs.nixlore.dev>
References: <239077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239077#issuecomment-1601997883
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same questions as in #226509:

- How is the prebuilt appliance useful on `aarch64-linux` if it's an x86 image? Does the `installCheck` of `libguestfs-with-appliance` pass?
- If yes, should we extend the platforms to `platforms.linux`?
