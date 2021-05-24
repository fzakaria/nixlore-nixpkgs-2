From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weechat-matrix script cannot find `matrix_sso_helper` binary
Date: Mon, 24 May 2021 10:13:49 +0000
Message-ID: <124186.c846939544@nixpkgs.nixlore.dev>
In-Reply-To: <124186@nixpkgs.nixlore.dev>
References: <124186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124186#issuecomment-846939544
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This solution looks reasonable (replace the wildcard by the actual file name and use `substituteInPlace` instead of `sed`). Would you mind opening a PR fixing this?
