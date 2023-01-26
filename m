From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_rssh: init at unstable-2023-01-09
Date: Thu, 26 Jan 2023 13:27:16 +0000
Message-ID: <209962.c1405007013@nixpkgs.nixlore.dev>
In-Reply-To: <209962@nixpkgs.nixlore.dev>
References: <209962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209962#issuecomment-1405007013
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would be great if we had this!
but building fails with
```
error: hash mismatch in fixed-output derivation '/nix/store/xpv5x9xs4x1fsphzqvh8n1zdy0f6bg7f-pam_rssh-unstable-2023-01-09-vendor.tar.gz.drv':
         specified: sha512-V0g0Fb30ejbfTFg5+0j2B9TGRqooyrGIZqOfCeqJSdS8VbeF5j0JkuHRICwGuWvAv5ieRVDF+ITgGd+Iuq+KnQ==
            got:    sha512-fvYjJvXKLEy1DRzY4iB2fkM863AV0UskA4mUVZgTzxL48P6eSThJt7RShRC75yoGLVvhcsU/xOcxs7NPmkwkVA==
```
