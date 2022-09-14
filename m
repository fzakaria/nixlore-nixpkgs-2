From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-runner has a single HOME for concurrent jobs
Date: Wed, 14 Sep 2022 16:10:02 +0000
Message-ID: <191136.c1246994458@nixpkgs.nixlore.dev>
In-Reply-To: <191136@nixpkgs.nixlore.dev>
References: <191136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191136#issuecomment-1246994458
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, okay. I worked around it by setting `HOME=$PWD` in my job.
