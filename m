From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.05: gitlab-runner is out of date with gitlab version
Date: Thu, 28 Oct 2021 16:05:21 +0000
Message-ID: <143170.c953988747@nixpkgs.nixlore.dev>
In-Reply-To: <143170@nixpkgs.nixlore.dev>
References: <143170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143170#issuecomment-953988747
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason we keep updating gitlab on 21.05 is security. If gitlab-runner 13.12.0 works fine with gitlab 14.4.0 and there are no security fixes in later releases of gitlab-runner, I see no reason to upgrade gitlab-runner.
