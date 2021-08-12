From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Added checks for new addon behaviour since v91
Date: Thu, 12 Aug 2021 08:47:19 +0000
Message-ID: <133504.rc687514664@nixpkgs.nixlore.dev>
In-Reply-To: <133504.rc687070354@nixpkgs.nixlore.dev>
References: <133504@nixpkgs.nixlore.dev> <133504.rc687070354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133504#discussion_r687514664
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24470,6 +24470,7 @@ with pkgs;
>    firefox-esr-wayland = wrapFirefox firefox-esr-91-unwrapped { forceWayland = true; };
>    firefox-esr-78 = wrapFirefox firefox-esr-78-unwrapped { };
>    firefox-esr-91 = wrapFirefox firefox-esr-91-unwrapped { };
> +  firefox-esr-unwrapped = firefoxPackages.firefox-esr-91;

True, but it seems a mistake by a previous committer as firefox-esr-wayland is v91. I will bump firefox-esr
