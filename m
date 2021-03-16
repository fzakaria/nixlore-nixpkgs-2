From: "ari-becker" <ari-becker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saml2aws: 2.28.0 -> 2.28.3
Date: Tue, 16 Mar 2021 12:11:27 +0000
Message-ID: <115558.c800207094@nixpkgs.nixlore.dev>
In-Reply-To: <115558@nixpkgs.nixlore.dev>
References: <115558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115558#issuecomment-800207094
X-GitHub-Login: ari-becker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be broken on `x86_64-darwin`.
```
github.com/versent/saml2aws/v2/pkg/provider/akamai
github.com/versent/saml2aws/v2/pkg/provider/f5apm
github.com/marshallbrekka/go-u2fhost/bytes
github.com/bearsh/hid
# github.com/bearsh/hid
ld: framework not found AppKit
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
github.com/versent/saml2aws/v2/pkg/provider/jumpcloud
github.com/versent/saml2aws/v2/pkg/provider/keycloak
github.com/versent/saml2aws/v2/pkg/page
github.com/versent/saml2aws/v2/pkg/provider/netiq
github.com/versent/saml2aws/v2/pkg/provider/onelogin
github.com/versent/saml2aws/v2/pkg/provider/pingfed
github.com/versent/saml2aws/v2/pkg/provider/pingone
github.com/versent/saml2aws/v2/pkg/provider/shell
github.com/versent/saml2aws/v2/pkg/provider/shibboleth
database/sql/driver
github.com/google/uuid
github.com/versent/saml2aws/v2/pkg/provider/shibbolethecp
builder for '/nix/store/g5fwk486pvs975g5p21fc8q5a671m6d9-saml2aws-2.28.3.drv' failed with exit code 1
error: build of '/nix/store/g5fwk486pvs975g5p21fc8q5a671m6d9-saml2aws-2.28.3.drv' failed
```
