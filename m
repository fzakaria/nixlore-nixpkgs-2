From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add cgit sub-service
Date: Wed, 20 Jan 2021 22:18:10 +0000
Message-ID: <109915.c763987294@nixpkgs.nixlore.dev>
In-Reply-To: <109915@nixpkgs.nixlore.dev>
References: <109915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109915#issuecomment-763987294
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hmenke I think a fair bit of the `settingsFormat` work you have done there is now merged right into nixpkgs. Something like this is equivalent:
```
format = pkgs.formats.ini { listAsDuplicates = true; };
```

See https://github.com/NixOS/nixpkgs/blob/ba5f50a76c352df9bbe8ca5771a20d014c10aa99/pkgs/pkgs-lib/formats.nix#L59..L84 for details.
