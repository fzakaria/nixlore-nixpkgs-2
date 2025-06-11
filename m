From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Wed, 11 Jun 2025 10:45:46 +0000
Message-ID: <113317.c2962184768@nixpkgs.nixlore.dev>
In-Reply-To: <113317@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#issuecomment-2962184768
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried rebasing this on nixos-unstable but now got:

```
html4_document.c: In function 'rb_html_document_s_read_io':
html4_document.c:49:52: error: passing argument 2 of 'xmlSetStructuredErrorFunc' from incompatible pointer type [-Wincompatible-pointer-types]
```
