From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Add note about how to commit new maintainers-list.nix entry
Date: Wed, 09 Aug 2023 18:14:32 +0000
Message-ID: <248013.rc1289006582@nixpkgs.nixlore.dev>
In-Reply-To: <248013.rc1288967308@nixpkgs.nixlore.dev>
References: <248013@nixpkgs.nixlore.dev> <248013.rc1288967308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248013#discussion_r1289006582
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -61,6 +61,8 @@ Pull requests should not be squash merged in order to keep complete commit messa
>  This means that, when addressing review comments in order to keep the pull request in an always mergeable status, you will sometimes need to rewrite your branch's history and then force-push it with `git push --force-with-lease`.
>  Useful git commands that can help a lot with this are `git commit --patch --amend` and `git rebase --interactive`. For more details consult the git man pages or online resources like [git-rebase.io](https://git-rebase.io/) or [The Pro Git Book](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History).
> 
> +If you add yourself as maintainer, use `maintainers: add <handle>` as commit message ([see also](https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers).

Yes, I would put the commit message format in as an example and change the template accordingly under "Submitting Changes" and also try to make it more obvious that changes to `maintainer-list.nix` should occur in a separate commit.

I think it might be reasonable to also normalize `doc/<page>:` and `lib/<module>:` commit messages or simply `doc:` and `lib:` for more general changes, but that isn't necessary here.
