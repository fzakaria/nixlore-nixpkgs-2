From: "dritter" <dritter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update jetbrains IDEs
Date: Sun, 02 Apr 2023 09:38:15 +0000
Message-ID: <223149.c1493280090@nixpkgs.nixlore.dev>
In-Reply-To: <223149@nixpkgs.nixlore.dev>
References: <223149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223149#issuecomment-1493280090
X-GitHub-Login: dritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I fixed the commit message.

@fabianhjr Yes, this package has not the best commit messages. I guess this is because it is not a single product, but multiple ones. Hence, it is not always easy to find a good commit message. In this case most of the products switched from 2022.3 to 2023.1 (as Jetbrains - the company - follows a quarterly release cycle), but goland went from 2022.3.3 to 2022.3.4.. It would be easier if we create one PR per product, but that would lead to a lot of new PRs.

@SuperSandro2000 @fabianhjr Would a commit message `jetbrains: update` (without version number) be ok?
