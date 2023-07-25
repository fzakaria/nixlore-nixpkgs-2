From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-runner docker executor broken since golang 1.20.6
Date: Tue, 25 Jul 2023 16:40:59 +0000
Message-ID: <245365.c1650178949@nixpkgs.nixlore.dev>
In-Reply-To: <245365@nixpkgs.nixlore.dev>
References: <245365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245365#issuecomment-1650178949
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only workaround I came up with so far was to rebuild gitlab-runner with Go 1.20.5 (which has security implications and would not recommend).
