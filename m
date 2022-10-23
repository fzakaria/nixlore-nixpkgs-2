From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] ocamlPackages.ppxlib: 0.24.0 -> 0.28.0
Date: Sun, 23 Oct 2022 17:46:08 +0000
Message-ID: <195515.c1288162834@nixpkgs.nixlore.dev>
In-Reply-To: <195515@nixpkgs.nixlore.dev>
References: <195515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195515#issuecomment-1288162834
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of upgrading directly to `ppxlib-0.28.0`, it is easier to first upgrade to version 0.27.0, because there is no compatibility between `ppxlib-0.28.0` and `bisect_ppx` yet.
