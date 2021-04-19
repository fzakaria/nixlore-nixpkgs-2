From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_Add_a_warning_comment_on_commits_that_violate_h?= =?utf-8?q?ttps://github.com/NixO=E2=80=A6?=
Date: Mon, 19 Apr 2021 16:40:11 +0000
Message-ID: <119859.rc616008010@nixpkgs.nixlore.dev>
In-Reply-To: <119859.rc615977326@nixpkgs.nixlore.dev>
References: <119859@nixpkgs.nixlore.dev> <119859.rc615977326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119859#discussion_r616008010
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/direct-push.yml b/.github/workflows/direct-push.yml
> @@ -0,0 +1,28 @@
> [...]
> +      uses: peter-evans/commit-comment@v1
> +      with:
> +        body: |
> +          @${{ github.actor }}, you pushed a commit directly to master/release branch
> +          instead of going through a Pull Request.
> +
> +          That's highly discouraged beyond the few exceptions listed
> +          on https://github.com/NixOS/nixpkgs/issues/118661.

https://github.com/NixOS/nixpkgs/issues/118661. I assume github has one markdown parser that handles all markdown so if it works here it should work everywhere?
