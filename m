From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slskd: init at 0.17.5
Date: Mon, 24 Apr 2023 16:54:41 +0000
Message-ID: <227059.rc1175558902@nixpkgs.nixlore.dev>
In-Reply-To: <227059.rc1174837985@nixpkgs.nixlore.dev>
References: <227059@nixpkgs.nixlore.dev> <227059.rc1174837985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227059#discussion_r1175558902
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/slskd/default.nix b/pkgs/servers/web-apps/slskd/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  };
> +
> +  runtimeDeps = [ mono ];
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_7_0;
> +  dotnet-runtime = dotnetCorePackages.aspnetcore_7_0;
> +
> +  projectFile = "slskd.sln";

No idea! I just did it that way following `buildDotnetModule`'s doc and it worked haha! First experience with .NET for me.
