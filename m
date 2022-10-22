From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Documentation: Add UML diagrams
Date: Sat, 22 Oct 2022 18:00:28 +0000
Message-ID: <192058.rc1002547357@nixpkgs.nixlore.dev>
In-Reply-To: <192058.rc987440107@nixpkgs.nixlore.dev>
References: <192058@nixpkgs.nixlore.dev> <192058.rc987440107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192058#discussion_r1002547357
X-GitHub-Login: drupol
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

I removed the `hydra` diagram. This idea is to make another diagram describing the hydra workflows.
