From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc: 2.32-35 -> 2.33-42
Date: Tue, 06 Jul 2021 14:21:49 +0000
Message-ID: <111616.c874804740@nixpkgs.nixlore.dev>
In-Reply-To: <111616@nixpkgs.nixlore.dev>
References: <111616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111616#issuecomment-874804740
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Hydra comparison is ruined by an unrelated problem in `python3Packages.faker`, but anyway if any regressions from the glibc update appear, it should be possible for us to handle during the usual `staging-next` stabilization.  Bootstrapping certainly was tested there for the three `-linux` platforms.
