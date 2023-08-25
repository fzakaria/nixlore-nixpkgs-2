From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: use overridePythonAttrs for overrides
Date: Fri, 25 Aug 2023 10:10:42 +0000
Message-ID: <251144.r1595393415@nixpkgs.nixlore.dev>
In-Reply-To: <251144@nixpkgs.nixlore.dev>
References: <251144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251144#pullrequestreview-1595393415
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thanks @lilyinstarlight, I had seen that builds were failing on Hydra due to an archive format being not recognized but was a bit surprised as to why exactly.

Thanks as well for explaining this fix, I will try to make sure to keep this in mind for other package, I maintain.

Mentioning #248187 for reference.

Reviewed-by: AkechiShiro <AkechiShiro@users.noreply.github.com>
