From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd depends on different derivation of systemd
Date: Thu, 01 Oct 2020 10:10:13 +0000
Message-ID: <98094.c702033346@nixpkgs.nixlore.dev>
In-Reply-To: <98094@nixpkgs.nixlore.dev>
References: <98094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98094#issuecomment-702033346
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally don't have time to go through systemd source code and analyse the usages `sd_path_lookup_*`  within the next week; and I'm a bit uncomfortable being a bottleneck blocking the entire release whilst nothing is functionally broken.   Help is welcome if we find it important to fix this before release!
