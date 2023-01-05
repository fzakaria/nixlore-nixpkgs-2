From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules.gitlab-runner: accept space in names
Date: Thu, 05 Jan 2023 10:43:24 +0000
Message-ID: <197286.c1372053946@nixpkgs.nixlore.dev>
In-Reply-To: <197286@nixpkgs.nixlore.dev>
References: <197286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197286#issuecomment-1372053946
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested this and it seems to work. There is a change in the name of the runners but not sure that's worth a release note. The "description" field is actually the same as "name" for gitlab-runner (this is confusing, why did you do that gitlab !): when using it, it overrides the hash mechanism so use it at your own expanse.
