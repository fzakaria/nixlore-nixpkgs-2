From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: v1.23.3+k3s1 -> v1.23.4+k3s1
Date: Sat, 12 Mar 2022 13:28:20 +0000
Message-ID: <161912.c1065883656@nixpkgs.nixlore.dev>
In-Reply-To: <161912@nixpkgs.nixlore.dev>
References: <161912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161912#issuecomment-1065883656
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First run of Bot:
https://r.ryantm.com/log/updatescript/k3s/2022-03-12.log
Script is broken.

Solutions seems to be:
`NIXPKGS_K3S_FOLDER=$(cd $(dirname ${BASH_SOURCE[0]}); pwd -P)/`

PR opened at #163844

Update: Bot is alive at  #164110 . But `NIXPKGS_K3S_FOLDER` problem persists.
