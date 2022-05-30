From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqalculate, qalculate-gtk: 4.1.1 -> 4.2.0
Date: Mon, 30 May 2022 14:22:49 +0000
Message-ID: <174586.c1141217943@nixpkgs.nixlore.dev>
In-Reply-To: <174586@nixpkgs.nixlore.dev>
References: <174586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174586#issuecomment-1141217943
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke the build on aarch64-linux, transitively breaking plasma.  The issue was shown even before merging in the OfBorg CI.
