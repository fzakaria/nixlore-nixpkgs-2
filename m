From: "5aaee9" <5aaee9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-runner docker executor broken since golang 1.20.6
Date: Wed, 09 Aug 2023 20:15:52 +0000
Message-ID: <245365.c1672084446@nixpkgs.nixlore.dev>
In-Reply-To: <245365@nixpkgs.nixlore.dev>
References: <245365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245365#issuecomment-1672084446
X-GitHub-Login: 5aaee9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dminuoso Try systemctl restart `gitlab-runner.service` and `docker.socket`
