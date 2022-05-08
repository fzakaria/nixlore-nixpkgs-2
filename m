From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sptlrx: add version test
Date: Sun, 08 May 2022 11:59:46 +0000
Message-ID: <171313.rc867480239@nixpkgs.nixlore.dev>
In-Reply-To: <171313.patch.569ea426b50f@nixpkgs.nixlore.dev>
References: <171313@nixpkgs.nixlore.dev> <171313.patch.569ea426b50f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171313#discussion_r867480239
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sptlrx/default.nix b/pkgs/applications/audio/sptlrx/default.nix
> @@ -1,20 +1,26 @@
> [...]
>    };
>  
> -  vendorSha256 = "sha256-l5gIbjB2rJyNmZBqrHo4kwClmAgjgDWHTs5KWzrfC08=";
> +  vendorSha256 = "sha256-/fqWnRQBpLNoTwqrFDKqQuv1r9do1voysBhLuj223S0=";
>  
>    ldflags = [ "-s" "-w" ];
>  
> +  passthru.tests.version = testVersion {

```suggestion
  passthru.tests.version = testers.testVersion {
```
