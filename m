From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Improvements to pathType, pathIsDirectory and pathIsRegularFile
Date: Wed, 19 Apr 2023 12:48:20 +0000
Message-ID: <224834.c1514677524@nixpkgs.nixlore.dev>
In-Reply-To: <224834@nixpkgs.nixlore.dev>
References: <224834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224834#issuecomment-1514677524
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I'd probably go for `directoryExists` instead of `existsDirectory`, this then also mimics `pathExists`
