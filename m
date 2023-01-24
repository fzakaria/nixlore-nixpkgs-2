From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 15.7.5 -> 15.8.1
Date: Tue, 24 Jan 2023 15:42:03 +0000
Message-ID: <212427.c1402160710@nixpkgs.nixlore.dev>
In-Reply-To: <212427@nixpkgs.nixlore.dev>
References: <212427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212427#issuecomment-1402160710
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitLab 15.8 deprecates[1] the use of an third party container registries, such as the official registry provided by the docker project. The NixOS GitLab module currently make use of the official docker registry and not the GitLab version. While this currently only a deprecation we should start looking into packaging and using the GitLab version [2]. 

Otherwise the changes look reasonable to me, but I'm currently unable to test them. 

[1]: https://docs.gitlab.com/ee/update/deprecations.html#support-for-third-party-registries
[2]: https://gitlab.com/gitlab-org/container-registry
