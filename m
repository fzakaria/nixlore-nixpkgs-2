From: "fballiano" <fballiano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Tue, 31 Jan 2023 17:18:45 +0000
Message-ID: <175000.rc1092252583@nixpkgs.nixlore.dev>
In-Reply-To: <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r1092252583
X-GitHub-Login: fballiano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/opensearch/default.nix b/pkgs/servers/search/opensearch/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +      --prefix PATH : "${lib.makeBinPath [ util-linux gnugrep coreutils ]}" \
> +      --set JAVA_HOME "${jre_headless}"
> +
> +    wrapProgram $out/bin/opensearch-plugin --set JAVA_HOME "${jre_headless}"
> +  '';
> +
> +  meta = {
> +    description = "Open Source, Distributed, RESTful Search Engine";

```suggestion
    description = "Open Source, Distributed, RESTful Search Engine";
    homepage = "https://github.com/opensearch-project/OpenSearch";
```
