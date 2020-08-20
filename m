From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkrom: init at 1.0.1
Date: Thu, 20 Aug 2020 18:39:35 +0000
Message-ID: <95842.r471879298@nixpkgs.nixlore.dev>
In-Reply-To: <95842@nixpkgs.nixlore.dev>
References: <95842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95842#pullrequestreview-471879298
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The build currently fails with:

```
  a2x: ERROR: "xsltproc"  --stringparam callout.graphics 0 --stringparam navig.graphics 0 --stringparam admon.textlabel 1 --stringparam admon.graphics 0  "/nix/store/wgiyabangmawlpjw3kkr0qlbgyl3qwrf-asciidoc-8.6.9/etc/asciidoc/docbook-xsl/manpage.xsl" "/build/source/mkrom.1.xml" returned non-zero exit status 5
```
