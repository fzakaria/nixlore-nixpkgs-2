From: "billewanick" <billewanick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pict-rs: init at 0.3.0-alpha.37
Date: Wed, 29 Sep 2021 02:20:24 +0000
Message-ID: <139681.c929768500@nixpkgs.nixlore.dev>
In-Reply-To: <139681@nixpkgs.nixlore.dev>
References: <139681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139681#issuecomment-929768500
X-GitHub-Login: billewanick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the protobuf argument and the PROTOC variables makes it build!
```zsh
❯ nix-build . -A pict-rs
/nix/store/vqy4kd9zpd0q524xnra06nbwdjriwq36-pict-rs-0.3.0-alpha.37
❯ ls /nix/store/vqy4kd9zpd0q524xnra06nbwdjriwq36-pict-rs-0.3.0-alpha.37
bin
❯ /nix/store/vqy4kd9zpd0q524xnra06nbwdjriwq36-pict-rs-0.3.0-alpha.37/bin/pict-rs
error: The following required arguments were not provided:
    --path <path>

USAGE:
    pict-rs --addr <addr> --max-file-size <max-file-size> --max-image-height <max-image-height> --max-image-width <max-image-width> --path <path>

For more information try --help
```
