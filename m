From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-pass: init at 1.2.0
Date: Tue, 27 Apr 2021 15:48:13 +0000
Message-ID: <120770.c827713709@nixpkgs.nixlore.dev>
In-Reply-To: <120770@nixpkgs.nixlore.dev>
References: <120770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120770#issuecomment-827713709
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Apr 27, 2021 at 05:30:29AM -0700, Sandro wrote:
>@SuperSandro2000 commented on this pull request.
>+  meta = with lib; {
>+    description = "A Plasma applet to access passwords from pass, the standard UNIX password manager";
>+    homepage = "https://github.com/KDE/plasma-pass";
>+    license = licenses.lgpl21Plus;
>+    maintainers = with maintainers; [ matthiasbeyer ];
>
>That's wrong. Someone can't just forward someones patch to nixpkgs from
>some other repo without consent of the author/maintainer. If you are
>opening this with your 2nd GitHub account please make this clear
>somewhere.

There are many people who prefer not to use GitHub for whatever reason,
including myself. We are forced to due to nixpkgs workflows. We have set
up a mailing list[1] to submit and review patches before submitting them
here. I do not see the problem with an extra layer of review before
submission here.

>If this behavior would be allowed then packages could be associated to
>maintainers which never agreed with that and create a false hint to
>someone who is interested in the package.

I really don't see a problem here. The person who is interested in the
package is typically the person in the maintainer field, I don't mind
shepharding the PR in the meantime for people who rather not use GitHub.

Cheers,
Will

[1] https://lists.sr.ht/~andir/nixpkgs-dev
