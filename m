From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openai-whisper: 20230124 -> 20230314
Date: Mon, 10 Apr 2023 14:30:11 +0000
Message-ID: <225507.rc1161769069@nixpkgs.nixlore.dev>
In-Reply-To: <225507.patch.0a84e544f370@nixpkgs.nixlore.dev>
References: <225507@nixpkgs.nixlore.dev> <225507.patch.0a84e544f370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225507#discussion_r1161769069
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-whisper/default.nix b/pkgs/development/python-modules/openai-whisper/default.nix
> @@ -56,7 +80,11 @@ buildPythonPackage rec {
> [...]
> +    "test_tokenizer"
>      "test_transcribe"
> +    # requires NVIDIA drivers
> +    "test_dtw_cuda_equivalence"
> +    "test_median_filter_equivalence"
>    ];
>  
>    meta = with lib; {

```suggestion
  meta = with lib; {
    changelog = "https://github.com/openai/whisper/blob/v$[version}/CHANGELOG.md";
```
