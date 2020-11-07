From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-rust: 1.8.18 -> 1.8.23
Date: Sat, 07 Nov 2020 19:50:09 +0000
Message-ID: <102856.c723486962@nixpkgs.nixlore.dev>
In-Reply-To: <102856@nixpkgs.nixlore.dev>
References: <102856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102856#issuecomment-723486962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102856` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- shadowsocks-rust
```
running 17 tests
test crypto::aead::test::increase_nonce_32_le ... ok
test crypto::aead::test::increase_nonce_64_le ... ok
test crypto::aead::test::increase_nonce_classic_le ... ok
test crypto::cipher::test_cipher::classic_bytes_to_key ... ok
test crypto::cipher::test_cipher::rc4_md5_key_iv ... ok
test crypto::ring::test::test_ring_aes128gcm ... ok
test crypto::ring::test::test_ring_aes256gcm ... ok
test crypto::ring::test::test_ring_chacha20poly1305 ... ok
test crypto::sodium::test::test_rust_crypto_cipher_chacha20 ... ok
test crypto::sodium::test::test_rust_crypto_cipher_chacha20_ietf ... ok
test crypto::sodium::test::test_rust_crypto_cipher_salsa20 ... ok
test crypto::sodium::test::test_rust_crypto_cipher_xchacha20_ietf_poly1305 ... ok
test crypto::sodium::test::test_rust_crypto_cipher_xsalsa20 ... ok
test plugin::test::generate_random_port ... FAILED
test crypto::rc4_md5::test::test_rc4_md5_cipher ... ok
test crypto::cipher::test_cipher::get_cipher ... ok
test crypto::table::test_table_cipher ... ok

failures:

---- plugin::test::generate_random_port stdout ----
thread 'plugin::test::generate_random_port' panicked at 'called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }', src/plugin/mod.rs:316:37
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    plugin::test::generate_random_port

test result: FAILED. 16 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out

error: test failed, to rerun pass '--lib'
```
