From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: don't disable decimal-float when cross-compiling
Date: Fri, 26 Mar 2021 15:58:58 +0000
Message-ID: <113747.c808331069@nixpkgs.nixlore.dev>
In-Reply-To: <113747@nixpkgs.nixlore.dev>
References: <113747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113747#issuecomment-808331069
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 there are a lot of jobs showing as "cancelled by user" for the first cross-trunk hydra eval containing this merge (https://hydra.nixos.org/eval/1656921), do you have permissions to restart them?

I know everything will rebuild at next staging-next merge but want to make sure this PR hasn't caused any regressions.
