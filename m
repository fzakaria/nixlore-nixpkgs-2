From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gitlab-runner`s are broken using podman's docker socket
Date: Sat, 18 Dec 2021 11:23:54 +0000
Message-ID: <151108.c997188428@nixpkgs.nixlore.dev>
In-Reply-To: <151108@nixpkgs.nixlore.dev>
References: <151108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151108#issuecomment-997188428
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if that's the responsibility of the gitlab-runner, podman, or the user that writes the system config. One thing we could do is expose the supplementary groups as a config option, so the user can add podman more easily.
