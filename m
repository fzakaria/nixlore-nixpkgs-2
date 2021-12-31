From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt5.qtsvg fails to build on x86_64-darwin [21.11]
Date: Fri, 31 Dec 2021 09:07:10 +0000
Message-ID: <152902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152902
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/162054046
This blocks the `nixpkgs-21.11-darwin` channel.

It was retried a few times on Hydra.  Someone with a compatible machine needs to look into this, I expect.  I tried simple manual eval-only bisection (hopefully without a mistake):

> There are only 'skip'ped commits left to test.
> The first bad commit could be any of:
> 6e0b7f0c7a779fb2f14bab2621861169525c6e67
> 065d1fad7a538e178260137b2c042d3348821798
> 4ce0b95905b039ae9e1dfdb59e8bae85f41fc06a
> ee8ff1d8282629d8ea90ae8770e97c65c062cc10
> 017fb54c28a3b4c703d4364dc611a3079b8ba48c
> 4ef54c9d1c07e7b1cf0004cb57233dff10fea033
> 5a9a0b1e33953251e2d239bb689625f2653fda2f
> 717b53d52f6f5c2a5a2a6d4496d19df07da4b4e2
> 6eb08df677ffd83643c830bb48603eec808fa45a
> ba906044ba5481bc5ff881b232b339c6173511d0
> 0350e81da5ed0569b2ac4e521517909a3649acd6
> 72121eb172199373efb89cc1b23cc5e0c540d0cd
> 0f4ec0a1b296a690749986f07f70b4a0f13677db
> 9eeff7536cd622661e1a5d26f806053c322958a5
> 66d2a5c98ce874f8e03d3ae049ded1c4b8385bea
> 9ce2035e4d1e0c358e6760e5c00d1302fc546e7c
> 8c68c6fa969d887f49a51cc784bce92d3a9e5c16
> c0ce302c5668539b3c4300f81e3cbb30a2d3a280
> 065fec456ff09d0ee34b1ea8564fe052e791602e
> 72ac7ea6a66f05e3efe4137466e3ae2d7b97ca6c
> c1968ed909b94f63a10aa7f460c798aedad6fce7
> a4a044265616155eb63dbd81a450cb174808561f
> We cannot bisect more!


and I can't see a clear candidate on the list of commits.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152902
