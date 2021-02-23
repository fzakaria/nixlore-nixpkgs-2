From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages set update
Date: Tue, 23 Feb 2021 15:06:09 +0000
Message-ID: <113761.c784267280@nixpkgs.nixlore.dev>
In-Reply-To: <113761@nixpkgs.nixlore.dev>
References: <113761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113761#issuecomment-784267280
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> python38Packages.SQLAlchemy tests are failing: https://termbin.com/gtcf1

Git bisect points to 84edcadb4abbcb6a2715b1b77510b62d30a50ae6 as culprit.
I opened https://github.com/sqlalchemy/sqlalchemy/issues/5969.
