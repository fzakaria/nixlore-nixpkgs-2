From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Thu, 28 Oct 2021 09:22:58 +0000
Message-ID: <118661.c953668737@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-953668737
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I like on GitLab is the setting where direct push is allowed based on conditions (like CI succeeding on that exact commit).

There are plenty of bad things a malicious or compromised committer can do that would pass CI, especially when you can change the CI that will run *within* that commit

Review is critical to a mature project
