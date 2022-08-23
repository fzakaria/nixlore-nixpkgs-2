From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin sandbox breaks Go 1.18 vendor download
Date: Tue, 23 Aug 2022 23:45:12 +0000
Message-ID: <182889.c1224998188@nixpkgs.nixlore.dev>
In-Reply-To: <182889@nixpkgs.nixlore.dev>
References: <182889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182889#issuecomment-1224998188
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [Console output `go_1_17`](https://pastebin.com/VmCyW8u6)
- [Console output `go_1_18`](https://pastebin.com/tDc5eirY) (that failed with `Get "https://example.com": x509: OSStatus -26276`)

Both using the patched `nix` through `nix-shell`.
