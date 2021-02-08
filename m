From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-iam-authenticator: 0.4.0 -> 0.5.2
Date: Mon, 08 Feb 2021 18:40:53 +0000
Message-ID: <109015.c775357934@nixpkgs.nixlore.dev>
In-Reply-To: <109015@nixpkgs.nixlore.dev>
References: <109015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109015#issuecomment-775357934
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ivankovnatsky I'm afk, could please double check that the version is reported correctly by the binary? 

Also, your last commit is removing stdenv that you added in the first commit, please squash those two commits so you end up with two commits one for the update and the other for ldflags.
