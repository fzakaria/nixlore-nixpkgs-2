From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: 0.14.0 -> 0.15.2
Date: Tue, 16 May 2023 23:29:50 +0000
Message-ID: <232312.rc1195779455@nixpkgs.nixlore.dev>
In-Reply-To: <232312.rc1195767470@nixpkgs.nixlore.dev>
References: <232312@nixpkgs.nixlore.dev> <232312.rc1195767470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232312#discussion_r1195779455
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/aerc/runtime-libexec.patch b/pkgs/applications/networking/mailreaders/aerc/runtime-libexec.patch
> @@ -0,0 +1,86 @@
> [...]
> + 	}
> + 
> + 	// Add fixed fallback locations
> +-	defaultDirs = append(defaultDirs, "/usr/local/libexec/aerc")
> +-	defaultDirs = append(defaultDirs, "/usr/local/share/aerc")
> +-	defaultDirs = append(defaultDirs, "/usr/libexec/aerc")
> +-	defaultDirs = append(defaultDirs, "/usr/share/aerc")
> ++	defaultDirs = append(defaultDirs, "@out@/libexec/aerc")

Fixed
