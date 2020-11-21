From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ledgerwallet: init at 0.1.2
Date: Sat, 21 Nov 2020 16:32:25 +0000
Message-ID: <104506.rc528215242@nixpkgs.nixlore.dev>
In-Reply-To: <104506.patch.9d3c9785effc@nixpkgs.nixlore.dev>
References: <104506@nixpkgs.nixlore.dev> <104506.patch.9d3c9785effc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104506#discussion_r528215242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ledgerwallet/default.nix b/pkgs/development/python-modules/ledgerwallet/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  buildInputs = [ libusb ];
> +  propagatedBuildInputs = [ cryptography click construct ecdsa hidapi intelhex pillow protobuf requests tabulate ];
> +
> +  meta = {
> +    homepage = "https://github.com/LedgerHQ/ledgerctl";
> +    description = "A library to control Ledger devices";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ xwvvvvwx ];

```suggestion
  meta = with lib; {
    homepage = "https://github.com/LedgerHQ/ledgerctl";
    description = "A library to control Ledger devices";
    license = licenses.mit;
    maintainers = with maintainers; [ xwvvvvwx ];
```
