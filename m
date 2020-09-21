From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Mon, 21 Sep 2020 09:48:15 +0000
Message-ID: <98316.c696012034@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-696012034
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am thinking of marking individual commits as reviewed using sign-off tags `git commit --allow-empty -s --squash <commit>`. That way we will see which commits were reviewed during rebase.

Maybe we should also use `--squash` instead of `--fixup` for ameliorations so that they do not disappear during rebase (though ideally, everything should be reviewed before autosquash).
