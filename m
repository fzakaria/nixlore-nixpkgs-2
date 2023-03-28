From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ffmpeg 5.1.2
Date: Tue, 28 Mar 2023 11:07:06 +0000
Message-ID: <223454.c1486658640@nixpkgs.nixlore.dev>
In-Reply-To: <223454@nixpkgs.nixlore.dev>
References: <223454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223454#issuecomment-1486658640
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu It's failing due to Steam. Indeed, `‘fmpeg_5` works fine.

```
[ERROR]   stderr) error: builder for '/nix/store/bikx7hzrpkhf4xfhf3a07y2am25kyifa-ffmpeg-5.1.2.drv' failed with exit code 1
[ERROR]   stderr) error: 1 dependencies of derivation '/nix/store/h3qjgw498g4bxg55whnya0vwpl23bksc-steam-run-usr-multi.drv' failed to build
[ERROR]   stderr) error: 1 dependencies of derivation '/nix/store/dvac9kn9n04sk2sll8w7l6isbvgvhs21-steam-usr-multi.drv' failed to build
[ERROR]   stderr) error: 1 dependencies of derivation '/nix/store/6ycrv83l4z84a7a84q0hm0acz2x5ixf1-steam-fhs.drv' failed to build
[ERROR]   stderr) error: 1 dependencies of derivation '/nix/store/6w0275kni48j82zc7a4v3i4f4vxng57v-steam-run-fhs.drv' failed to build
[ERROR]   stderr) error: 1 dependencies of derivation '/nix/store/z3jnix6rm42ldayhj6f2q74c3gb5li4a-steam-run.drv' failed to build
[ERROR]   stderr) error: 1 dependencies of derivation '/nix/store/1fkhllj83wlhqannb0wkhj2y0239sq6s-steam.drv' failed to build
[ERROR]   stderr) error: 1 dependencies of derivation '/nix/store/mk783bl3p8dmikgfh94mhwwaqh8brpf9-steam-run.drv' failed to build
[ERROR]   stderr) error: 1 dependencies of derivation '/nix/store/9m8c2k0jnaqwmkhgx9c927ppm5vba90c-system-path.drv' failed to build
[ERROR]   stderr) error: 1 dependencies of derivation '/nix/store/s3fk6qysii4b7bhfdciip75r8qdiwmjh-system-path.drv' failed to build
```
