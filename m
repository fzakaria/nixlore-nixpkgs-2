From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.txtai: init at 5.5.1
Date: Wed, 02 Aug 2023 05:19:11 +0000
Message-ID: <246489.rc1281406581@nixpkgs.nixlore.dev>
In-Reply-To: <246489.rc1280524175@nixpkgs.nixlore.dev>
References: <246489@nixpkgs.nixlore.dev> <246489.rc1280524175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246489#discussion_r1281406581
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +  model = [ onnx onnxruntime ];
> +  pipeline-audio = [ onnx onnxruntime soundfile scipy ttstokenizer ];
> +  pipeline-data = [ beautifulsoup4 nltk pandas tika ];
> +  pipeline-image = [ imagehash pillow timm ];
> +  pipeline-text = [ fasttext sentencepiece ];
> +  pipeline-train = [ accelerate onnx onnxmltools onnxruntime ];
> +  pipeline = pipeline-audio ++ pipeline-data ++ pipeline-image ++ pipeline-text ++ pipeline-train;
> +  similarity = [

You can resolve this if you disagree this is necessary, but I still think it would be a huge readability improvement.
