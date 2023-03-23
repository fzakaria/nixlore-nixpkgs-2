From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Thu, 23 Mar 2023 18:01:13 +0000
Message-ID: <222273.rc1146603073@nixpkgs.nixlore.dev>
In-Reply-To: <222273.rc1146526890@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.rc1146526890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1146603073
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/tts/default.nix b/pkgs/tools/audio/tts/default.nix
> @@ -184,6 +184,8 @@ python.pkgs.buildPythonApplication rec {
>      "tests/vocoder_tests/test_multiband_melgan_train.py"
>      "tests/vocoder_tests/test_melgan_train.py"
>      "tests/vocoder_tests/test_wavernn_train.py"
> +    # throttles CI

The test stalls when I ran several builds in parallel on the same machine. I'll rephrase it
