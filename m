From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxefmsynth: init at 1.3.5
Date: Fri, 02 Apr 2021 19:30:14 +0000
Message-ID: <108859.rc606386212@nixpkgs.nixlore.dev>
In-Reply-To: <108859.patch.b052255e34da@nixpkgs.nixlore.dev>
References: <108859@nixpkgs.nixlore.dev> <108859.patch.b052255e34da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108859#discussion_r606386212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/oxefmsynth/default.nix b/pkgs/applications/audio/oxefmsynth/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    install -Dm644 oxevst64.so -t $out/lib/lxvst
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/oxesoft/oxefmsynth";
> +    description = "An open source VST 2.4 instrument plugin";
> +    maintainers = [ maintainers.hirenashah ];
> +    platforms = intersectLists platforms.x86_64 platforms.linux;

```suggestion
    platforms = [ "x86_64-linux" ];
```
