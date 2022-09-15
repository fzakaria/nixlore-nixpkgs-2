From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDotnetModule: several usability improvements
Date: Thu, 15 Sep 2022 19:30:08 +0000
Message-ID: <190403.c1248523299@nixpkgs.nixlore.dev>
In-Reply-To: <190403@nixpkgs.nixlore.dev>
References: <190403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190403#issuecomment-1248523299
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the `--keep-sources` flag and trapped `INT` + `TERM` as well as `EXIT`, as suggested by Sandro and Marek.
