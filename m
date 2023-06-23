From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] awsebcli: 3.20.6 -> 3.20.7
Date: Fri, 23 Jun 2023 10:57:44 +0000
Message-ID: <239336.c1604109633@nixpkgs.nixlore.dev>
In-Reply-To: <239336@nixpkgs.nixlore.dev>
References: <239336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239336#issuecomment-1604109633
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada   so ... this is first for me

backport failed because requests wasnt backported 
so options
1) don't backport awsebcli
2) backport requests
3) loosen requests requirement

I am not sure how I can make changes to this branch 

I think awsebcl is not popular enough, so I am leaning towards 1)
