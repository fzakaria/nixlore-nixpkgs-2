From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: enable CoreML support
Date: Mon, 26 Jun 2023 12:29:19 +0000
Message-ID: <239899.rc1242117997@nixpkgs.nixlore.dev>
In-Reply-To: <239899.patch.44ecf1cd185c@nixpkgs.nixlore.dev>
References: <239899@nixpkgs.nixlore.dev> <239899.patch.44ecf1cd185c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239899#discussion_r1242117997
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19169,7 +19169,7 @@ with pkgs;
>    openai-whisper = with python3.pkgs; toPythonApplication openai-whisper;
>  
>    openai-whisper-cpp = callPackage ../tools/audio/openai-whisper-cpp {

```suggestion
  openai-whisper-cpp = darwin.apple_sdk_11_0.callPackage ../tools/audio/openai-whisper-cpp {
```
