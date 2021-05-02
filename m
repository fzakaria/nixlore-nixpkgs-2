From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chia-blockchain
Date: Sun, 02 May 2021 10:59:41 +0000
Message-ID: <121492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121492
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Chia is a new blockchain by the creator of BitTorrent which uses proof of (storage) space to verify transactions which is a lot more economical than the ~4.5GW of GPU power the Ethereum network currently uses.

The CLI is Python and the optional GUI is Electron.

**Metadata**

```Nix
{
  pname = "chia";
  version = "1.1.3";

  src = fetchFromGitHub {
    owner = "Chia-Network";
    repo = "chia-blockchain";
    rev = version;
    sha256 = "0z6yhgjz1y6qfmbi30c64366whc8r620slw9wbn2g3d7p31x7kk9";
  };

  meta = with lib; {
    homepage = "https://www.chia.net/";
    description = "Chia is a modern cryptocurrency built from scratch, designed to be efficient, decentralized, and secure.";
    license = with licenses; [ asl20 ];
    platforms = platforms.all;
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121492
