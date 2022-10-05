From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Documentation: Add UML diagrams
Date: Wed, 05 Oct 2022 00:51:28 +0000
Message-ID: <192058.rc987440591@nixpkgs.nixlore.dev>
In-Reply-To: <192058.patch.b3faf764dff7@nixpkgs.nixlore.dev>
References: <192058@nixpkgs.nixlore.dev> <192058.patch.b3faf764dff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192058#discussion_r987440591
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/diagrams/pull-request.plantuml b/doc/diagrams/pull-request.plantuml
> @@ -0,0 +1,71 @@
> [...]
> +  |Github|
> +  if (pull request has backport labels?) is (yes) then
> +    :<&plus> CI: Create backport pull request(s)>
> +  else (no)
> +  endif
> +  fork again
> +  |Maintainer|
> +  :<&heart> Thanks the contributor;

Maybe
```suggestion
  :<&heart> Thank the contributor;
```
to match the other verb forms.
