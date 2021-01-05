From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: Fix invalid download URL (404)
Date: Tue, 05 Jan 2021 13:38:30 +0000
Message-ID: <108471.r561793126@nixpkgs.nixlore.dev>
In-Reply-To: <108471@nixpkgs.nixlore.dev>
References: <108471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108471#pullrequestreview-561793126
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Didn't test a build since I don't have a macOS, but the SHA256 from the link matches:

```
❯ nix-prefetch-url https://github.com/VSCodium/vscodium/releases/download/1.52.1/VSCodium-darwin-x64-1.52.1.zip
[91.6 MiB DL]
path is '/nix/store/ar2njxkm6xwcicpshdvjxzwaiq9hz8z4-VSCodium-darwin-x64-1.52.1.zip'
168g34v2b8r1pdbnqrs0c0k9aa60n5rspixziywnq7m61i23nlgd
```

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
