From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Documentation: Add UML diagrams
Date: Wed, 05 Oct 2022 06:35:47 +0000
Message-ID: <192058.rc987576537@nixpkgs.nixlore.dev>
In-Reply-To: <192058.rc987440107@nixpkgs.nixlore.dev>
References: <192058@nixpkgs.nixlore.dev> <192058.rc987440107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192058#discussion_r987576537
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/diagrams/pull-request.plantuml b/doc/diagrams/pull-request.plantuml
> @@ -0,0 +1,71 @@
> [...]
> +  :<&bolt> Start new jobset build>
> +  if (Evaluation is green?) is (no) then
> +
> +  stop
> +  else (yes)
> +  endif
> +
> +  :<&cog> Update channel and git branch>

There are more diagrams in the pipeline, including the CI process. This PR is about setting up a few conventions for adding more graphical documentation. We can link them up once we get there.

Channels and release management should of course be documented right here in the manual, but we'll approach this when it's
time.
