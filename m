From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkrom: init at 1.0.1
Date: Fri, 21 Aug 2020 13:56:18 +0000
Message-ID: <95842.c678303657@nixpkgs.nixlore.dev>
In-Reply-To: <95842@nixpkgs.nixlore.dev>
References: <95842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95842#issuecomment-678303657
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have pushed some changes:

* Move asciidoc to `nativeBuildInputs`
* Use `asciidoc-full` to avoid the need to explicitly specify `xsltproc` and `docbook-xsl` dependencies.
* The release is very old. Update to a more recent version, which does not have a broken `CMakeLists.txt` file.
