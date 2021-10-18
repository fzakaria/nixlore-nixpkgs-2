From: "bascht" <bascht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix logseq unable to run by pinning electron version
Date: Mon, 18 Oct 2021 09:18:45 +0000
Message-ID: <137023.c945572828@nixpkgs.nixlore.dev>
In-Reply-To: <137023@nixpkgs.nixlore.dev>
References: <137023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137023#issuecomment-945572828
X-GitHub-Login: bascht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fufexan as to @SuperSandro2000's comment: I don't think the package update alone will fix the issue. It still needs the pinned electron version from this PR. It's just perpetually lagging behind since logseq is publishing new versions almost weekly. (They're on 0.4.4 now)
