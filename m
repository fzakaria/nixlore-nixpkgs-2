From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pianotrans: init at 1.0
Date: Sat, 12 Mar 2022 13:46:55 +0000
Message-ID: <163568.rc825303950@nixpkgs.nixlore.dev>
In-Reply-To: <163568.rc825301947@nixpkgs.nixlore.dev>
References: <163568@nixpkgs.nixlore.dev> <163568.rc825301947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163568#discussion_r825303950
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/piano-transcription-inference/default.nix b/pkgs/development/python-modules/piano-transcription-inference/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-nbhuSkXuWrekFxwdNHaspuag+3K1cKwq90IpATBpWPY=";
> +  };
> +
> +  checkpoint = fetchurl {
> +    name = "piano-transcription-inference.pth";
> +    url = "https://zenodo.org/record/4034264/files/CRNN_note_F1%3D0.9677_pedal_F1%3D0.9186.pth?download=1";
> +    sha256 = "sha256-w/qXMHJb9Kdi8cFLyAzVmG6s2gGwJvWkolJc1geHYUE=";

No, the checkpoint is relatively stable.

But a comment will still help, I'll add one.
