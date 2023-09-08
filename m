From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-07
Date: Fri, 08 Sep 2023 21:51:00 +0000
Message-ID: <253854.c1712263146@nixpkgs.nixlore.dev>
In-Reply-To: <253854@nixpkgs.nixlore.dev>
References: <253854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253854#issuecomment-1712263146
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to come from multiple-outputs.sh which would be a stdenv rebuild UnU

```
pkgs/build-support/setup-hooks/multiple-outputs.sh
86-    prependToVar configureFlags \
87:        --bindir="${!outputBin}"/bin --sbindir="${!outputBin}"/sbin \
88-        --includedir="${!outputInclude}"/include --oldincludedir="${!outputInclude}"/include \
89-        --mandir="${!outputMan}"/share/man --infodir="${!outputInfo}"/share/info \
90-        --docdir="${!outputDoc}"/share/doc/"${shareDocName}" \
91-        --libdir="${!outputLib}"/lib --libexecdir="${!outputLib}"/libexec \
92-        --localedir="${!outputLib}"/share/locale
```
