From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nice-dcv-client: init at 2020.2.1737-1
Date: Mon, 23 Nov 2020 18:57:06 +0000
Message-ID: <103939.rc528927331@nixpkgs.nixlore.dev>
In-Reply-To: <103939.patch.7e8e71f73e37@nixpkgs.nixlore.dev>
References: <103939@nixpkgs.nixlore.dev> <103939.patch.7e8e71f73e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103939#discussion_r528927331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/nice-dcv-client/default.nix b/pkgs/applications/networking/remote/nice-dcv-client/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "NICE DCV is a high-performance remote display protocol";
> +    homepage = "https://aws.amazon.com/hpc/dcv/";
> +    license = licenses.unfree;
> +    platforms = stdenv.lib.platforms.linux;
> +    maintainers = [ maintainers.rmcgibbo ];

```suggestion
  meta = with stdenv.lib; {
    description = "NICE DCV is a high-performance remote display protocol";
    homepage = "https://aws.amazon.com/hpc/dcv/";
    license = licenses.unfree;
    platforms = platforms.linux;
    maintainers = with maintainers; [ rmcgibbo ];
```
