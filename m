From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bintools-wrapper: remove redundant arg
Date: Fri, 13 Nov 2020 21:29:43 +0000
Message-ID: <103053.r530427773@nixpkgs.nixlore.dev>
In-Reply-To: <103053@nixpkgs.nixlore.dev>
References: <103053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103053#pullrequestreview-530427773
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I'm late. LGTM, thanks!. 
Reading the git history about this flag, seem to be okay to remove it:
>The -macosx_version_min flag isn't strictly necessary since that's already handled by MACOSX_DEPLOYMENT_TARGET.
https://github.com/NixOS/nixpkgs/commit/a826b49c97bcc9d8365b5d18aeec8087116d195d

>the compiler always adds the flag [`-macos_version_min`] based on the variable [`MACOSX_DEPLOYMENT_TARGET`], overriding this original one, it's not really necessary. Added it just in case but should be fine to leave out if you're concerned about it. https://github.com/NixOS/nixpkgs/pull/77632#discussion_r366503797
