From: "dritter" <dritter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: autocommit updates
Date: Wed, 16 Aug 2023 20:55:10 +0000
Message-ID: <247240.c1681259130@nixpkgs.nixlore.dev>
In-Reply-To: <247240@nixpkgs.nixlore.dev>
References: <247240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247240#issuecomment-1681259130
X-GitHub-Login: dritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw. @Janik-Haag I hope I cleared the confusion a bit. If not, here is a more high-level explanation:

The recent commits I did when updating the jetbrains IDEs followed the form:
```
<subject>

<list of updates>
```
This form is similar to the PRs, which have naturally a subject. See the Commits [here](https://github.com/NixOS/nixpkgs/pull/244320/commits), [here](https://github.com/NixOS/nixpkgs/pull/244179/commits) as Examples. And even Commits from others seem to include just the Subject line: [here](https://github.com/NixOS/nixpkgs/pull/232308/commits) and [here](https://github.com/NixOS/nixpkgs/pull/243265/commits).

The inconsistency in the commit messages is IMHO a good reason for this Change.

If we decide to drop the subject line and just list the updates, this PR would be much simpler (no need to calculate min/max Versions etc).

In this PR I went with the first approach. Thus the complexity.

Please let me know if there is anything unclear.
