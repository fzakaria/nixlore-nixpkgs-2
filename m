From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yubico-piv-tool 2.2.1 on darwin on 22.11
Date: Mon, 12 Dec 2022 04:44:07 +0000
Message-ID: <205714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205714
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build yubico-piv-tool

### Build log
```
In file included from /nix/store/pq3rqbpmxby9v4qzwasgi4w6np3r3kxv-openssl-3.0.7-dev/include/openssl/bn.h:26:
/nix/store/pq3rqbpmxby9v4qzwasgi4w6np3r3kxv-openssl-3.0.7-dev/include/openssl/crypto.h:181:5: error: unknown type name 'OSSL_LIB_CTX'
    OSSL_LIB_CTX *ctx;
    ^
/nix/store/pq3rqbpmxby9v4qzwasgi4w6np3r3kxv-openssl-3.0.7-dev/include/openssl/crypto.h:238:54: error: unknown type name 'CRYPTO_EX_DATA'
typedef void CRYPTO_EX_new (void *parent, void *ptr, CRYPTO_EX_DATA *ad,
                                                     ^
/nix/store/pq3rqbpmxby9v4qzwasgi4w6np3r3kxv-openssl-3.0.7-dev/include/openssl/crypto.h:240:55: error: unknown type name 'CRYPTO_EX_DATA'; did you mean 'CRYPTO_EX_new'?
typedef void CRYPTO_EX_free (void *parent, void *ptr, CRYPTO_EX_DATA *ad,
                                                      ^
/nix/store/pq3rqbpmxby9v4qzwasgi4w6np3r3kxv-openssl-3.0.7-dev/include/openssl/crypto.h:238:14: note: 'CRYPTO_EX_new' declared here
typedef void CRYPTO_EX_new (void *parent, void *ptr, CRYPTO_EX_DATA *ad,
             ^
/nix/store/pq3rqbpmxby9v4qzwasgi4w6np3r3kxv-openssl-3.0.7-dev/include/openssl/crypto.h:242:28: error: unknown type name 'CRYPTO_EX_DATA'
typedef int CRYPTO_EX_dup (CRYPTO_EX_DATA *to, const CRYPTO_EX_DATA *from,
                           ^
/nix/store/pq3rqbpmxby9v4qzwasgi4w6np3r3kxv-openssl-3.0.7-dev/include/openssl/crypto.h:242:54: error: unknown type name 'CRYPTO_EX_DATA'
typedef int CRYPTO_EX_dup (CRYPTO_EX_DATA *to, const CRYPTO_EX_DATA *from,
                                                     ^
/nix/store/pq3rqbpmxby9v4qzwasgi4w6np3r3kxv-openssl-3.0.7-dev/include/openssl/crypto.h:255:52: error: unknown type name 'CRYPTO_EX_DATA'
int CRYPTO_new_ex_data(int class_index, void *obj, CRYPTO_EX_DATA *ad);
                                                   ^
/nix/store/pq3rqbpmxby9v4qzwasgi4w6np3r3kxv-openssl-3.0.7-dev/include/openssl/crypto.h:256:41: error: unknown type name 'CRYPTO_EX_DATA'
int CRYPTO_dup_ex_data(int class_index, CRYPTO_EX_DATA *to,
                                        ^
/nix/store/pq3rqbpmxby9v4qzwasgi4w6np3r3kxv-openssl-3.0.7-dev/include/openssl/crypto.h:257:30: error: unknown type name 'CRYPTO_EX_DATA'
                       const CRYPTO_EX_DATA *from);
                             ^
/nix/store/pq3rqbpmxby9v4qzwasgi4w6np3r3kxv-openssl-3.0.7-dev/include/openssl/crypto.h:259:54: error: unknown type name 'CRYPTO_EX_DATA'
void CRYPTO_free_ex_data(int class_index, void *obj, CRYPTO_EX_DATA *ad);
                                                     ^
/nix/store/pq3rqbpmxby9v4qzwasgi4w6np3r3kxv-openssl-3.0.7-dev/include/openssl/crypto.h:262:54: error: unknown type name 'CRYPTO_EX_DATA'
int CRYPTO_alloc_ex_data(int class_index, void *obj, CRYPTO_EX_DATA *ad,
                                                     ^
/nix/store/pq3rqbpmxby9v4qzwasgi4w6np3r3kxv-openssl-3.0.7-dev/include/openssl/crypto.h:269:24: error: unknown type name 'CRYPTO_EX_DATA'
int CRYPTO_set_ex_data(CRYPTO_EX_DATA *ad, int idx, void *val);
                       ^
/nix/store/pq3rqbpmxby9v4qzwasgi4w6np3r3kxv-openssl-3.0.7-dev/include/openssl/crypto.h:270:32: error: unknown type name 'CRYPTO_EX_DATA'
void *CRYPTO_get_ex_data(const CRYPTO_EX_DATA *ad, int idx);
                               ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[2]: *** [ykcs11/CMakeFiles/ykcs11.dir/build.make:146: ykcs11/CMakeFiles/ykcs11.dir/objects.c.o] Error 1
```

### Notify maintainers
@viraptor @anthonyroussel (yes, it's a note to self)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.1`
 - channels(viraptor): `"home-manager-21.11.tar.gz, nixpkgs-22.11-darwin, unstable"`
 - channels(root): `"nixpkgs-22.11-darwin"`
 - nixpkgs: `/Users/viraptor/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205714
