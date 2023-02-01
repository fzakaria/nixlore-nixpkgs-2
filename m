From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pianotrans: init at 1.0
Date: Wed, 01 Feb 2023 01:00:21 +0000
Message-ID: <163568.rc1092643259@nixpkgs.nixlore.dev>
In-Reply-To: <163568.patch.540861c5f870@nixpkgs.nixlore.dev>
References: <163568@nixpkgs.nixlore.dev> <163568.patch.540861c5f870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163568#discussion_r1092643259
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/piano-transcription-inference/default.nix b/pkgs/development/python-modules/piano-transcription-inference/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  };
> +
> +  checkpoint = fetchurl {
> +    name = "piano-transcription-inference.pth";
> +    # The download url can be found in
> +    # https://github.com/qiuqiangkong/piano_transcription_inference/blob/master/piano_transcription_inference/inference.py
> +    url = "https://zenodo.org/record/4034264/files/CRNN_note_F1%3D0.9677_pedal_F1%3D0.9186.pth?download=1";
> +    sha256 = "sha256-w/qXMHJb9Kdi8cFLyAzVmG6s2gGwJvWkolJc1geHYUE=";

```suggestion
    hash = "sha256-w/qXMHJb9Kdi8cFLyAzVmG6s2gGwJvWkolJc1geHYUE=";
```
