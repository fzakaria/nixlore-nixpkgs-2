From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] auditwheel: init at 4.0.0
Date: Tue, 11 May 2021 17:11:38 +0000
Message-ID: <122607.c838847038@nixpkgs.nixlore.dev>
In-Reply-To: <122607@nixpkgs.nixlore.dev>
References: <122607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122607#issuecomment-838847038
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, you might need to ensure `patchelf` is on the PATH, or patch this function:
https://github.com/pypa/auditwheel/blob/28964eff2814bc1f4f8167cdf583f242165a328a/auditwheel/patcher.py#L28-L32
