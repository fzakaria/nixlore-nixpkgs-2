From: "zhenyavinogradov" <zhenyavinogradov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 13.0.1 -> 13.1.0
Date: Mon, 29 Jun 2020 07:54:29 +0000
Message-ID: <91239.c650995760@nixpkgs.nixlore.dev>
In-Reply-To: <91239@nixpkgs.nixlore.dev>
References: <91239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91239#issuecomment-650995760
X-GitHub-Login: zhenyavinogradov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this binary is only created when tests are run and should be removed automatically when tests are completed, I'm not sure why it doesn't happen

https://gitlab.com/gitlab-org/gitlab-runner/blob/v13.1.0/helpers/process/killer_test.go#L138
