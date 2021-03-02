From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Tue, 02 Mar 2021 19:27:05 +0000
Message-ID: <114024.c789155329@nixpkgs.nixlore.dev>
In-Reply-To: <114024@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#issuecomment-789155329
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The missing ICD and automatic `hardware.opengl.driSupport = true` fixes are in my branch now, but I'll wait to open a PR, I really want to fix @starcraft66's issue. Also, it just occurred to me, did you test Proton 5.0, with DXVK, without my patches? Since the issue likely has to do with DXVK and vulkan, I'd like to make sure it really stops working because of this pull.
