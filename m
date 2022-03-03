From: "glglwty" <glglwty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub doesn't work if there is a branch and tag with the same name
Date: Thu, 03 Mar 2022 02:52:32 +0000
Message-ID: <162454.c1057613825@nixpkgs.nixlore.dev>
In-Reply-To: <162454@nixpkgs.nixlore.dev>
References: <162454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162454#issuecomment-1057613825
X-GitHub-Login: glglwty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a straightforward solution is to do a cleanup and add `refs/tag` to any non-commit-hash revisions, then add some check to `fetchFromGitHub`?
