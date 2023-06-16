From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mermaid-filter: init at 1.4.6
Date: Fri, 16 Jun 2023 07:20:12 +0000
Message-ID: <236667.rc1231880509@nixpkgs.nixlore.dev>
In-Reply-To: <236667.patch.0de6d03421dc@nixpkgs.nixlore.dev>
References: <236667@nixpkgs.nixlore.dev> <236667.patch.0de6d03421dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236667#discussion_r1231880509
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mermaid-filter/default.nix b/pkgs/tools/misc/mermaid-filter/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  postInstall = ''
> +    wrapProgram $out/bin/mermaid-filter \
> +      --set PUPPETEER_EXECUTABLE_PATH ${chromium}/bin/chromium
> +  '';
> +
> +  meta = with lib; {
> +    description = "Pandoc filter for creating diagrams in mermaid syntax blocks in markdown docs";
> +    homepage = "https://github.com/${owner}/${repo}";

```suggestion
    homepage = "https://github.com/raghur/mermaid-filter";
```
and one more thing
