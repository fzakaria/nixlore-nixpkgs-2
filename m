From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] substudy: init at 0.6.10
Date: Tue, 11 Jun 2024 21:46:32 +0000
Message-ID: <256309.c2161653491@nixpkgs.nixlore.dev>
In-Reply-To: <256309@nixpkgs.nixlore.dev>
References: <256309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256309#issuecomment-2161653491
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
substudy> error[E0310]: the parameter type `T` may not live long enough
substudy>     --> /build/substudy-0.4.5-vendor.tar.gz/rustc-serialize/src/serialize.rs:1155:5
substudy>      |
substudy> 1155 |     fn decode<D: Decoder>(d: &mut D) -> Result<Cow<'static, T>, D::Error> {
substudy>      |     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
substudy>      |     |
substudy>      |     the parameter type `T` must be valid for the static lifetime...
substudy>      |     ...so that the type `T` will meet its required lifetime bounds...
...
substudy> error: could not compile `rustc-serialize` (lib) due to 1 previous error
```
