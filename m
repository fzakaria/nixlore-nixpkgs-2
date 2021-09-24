From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceres-solver: 2.0.0 split outputs, build dynamic, default with blas
Date: Fri, 24 Sep 2021 22:19:17 +0000
Message-ID: <139268.c926948705@nixpkgs.nixlore.dev>
In-Reply-To: <139268@nixpkgs.nixlore.dev>
References: <139268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139268#issuecomment-926948705
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 Indeed yes! I can confirm that converting Ceres to GNUInstallDirs causes it to split in a way that is usable for my down-tree packages. I've pushed an updated commit which patches in my change from https://github.com/ceres-solver/ceres-solver/pull/706.
