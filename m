From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] CODEOWNERS: add @NixOS/systemd for systemd files
Date: Sat, 19 Mar 2022 12:19:05 +0000
Message-ID: <164850.c1073000167@nixpkgs.nixlore.dev>
In-Reply-To: <164850@nixpkgs.nixlore.dev>
References: <164850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164850#issuecomment-1073000167
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only adding `@NixOS/systemd` won't work since the team itself has no write access (and same to `@NixOS/darwin-maintainers`). I think you will need to manually list the team members that have write access in this repo.

(There is also #162044 that tries to remove non-committer users/teams from the file)
