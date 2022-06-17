From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gimp:_2.10.30_=E2=86=92_2.10.32?=
Date: Fri, 17 Jun 2022 14:05:24 +0000
Message-ID: <178023.c1158906582@nixpkgs.nixlore.dev>
In-Reply-To: <178023@nixpkgs.nixlore.dev>
References: <178023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178023#issuecomment-1158906582
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked that loading JXL files (https://github.com/libjxl/testdata/blob/f5158aa87916ffad4b5497bd1edf3ebab8aadbab/jxl/splines.jxl) works, closure size increase marginal:
```
/nix/store/9a4d3l3x4bja2h088mar59bdjd7cbpbv-gimp-2.10.32 851.9M 
/nix/store/s803clnqxqvjrfz9y03nrsa162xc78cz-gimp-2.10.32 882.2M
```
