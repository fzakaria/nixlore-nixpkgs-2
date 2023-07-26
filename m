From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-runner module re-registers too often.
Date: Wed, 26 Jul 2023 17:46:22 +0000
Message-ID: <158284.c1652248041@nixpkgs.nixlore.dev>
In-Reply-To: <158284@nixpkgs.nixlore.dev>
References: <158284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158284#issuecomment-1652248041
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note as well that the entire `gitlab-runner` registration workflow is currently [in flux](https://gitlab.com/gitlab-org/gitlab/-/issues/387993). It appears that in the future you will instead [need an access token to register](https://docs.gitlab.com/ee/ci/runners/new_creation_workflow.html#creating-runners-programmatically). Due to this change it is currently not possible to specify `tagList` using the `gitlab-runner` NixOS module.
