From: "richardlarocque" <richardlarocque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vouch-proxy: init at 0.23.1
Date: Tue, 06 Apr 2021 17:25:15 +0000
Message-ID: <118615.rc608044187@nixpkgs.nixlore.dev>
In-Reply-To: <118615.rc607251878@nixpkgs.nixlore.dev>
References: <118615@nixpkgs.nixlore.dev> <118615.rc607251878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118615#discussion_r608044187
X-GitHub-Login: richardlarocque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/vouch-proxy/default.nix b/pkgs/servers/vouch-proxy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "vouch-proxy";
> +    rev = "v0.23.1";
> +    sha256 = "00nraynyscaxns3c6lpwq7pscflhj87yzy6474biqbp04qyn3m36";
> +  };
> +
> +  vendorSha256 = "1yiagqg0x6n8mail0zz4400bpjvz49kbncm5km2nhapx6znzvghm";
> +
> +  doCheck = false;

I believe the issue is that their tests expect to be invoked by some non-standard wrapper scripts, which the nixpkgs builders knows nothing about.  It probably could be worked around with sufficient effort.
