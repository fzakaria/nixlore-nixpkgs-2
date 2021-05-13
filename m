From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: fix evaluation when NAT is enabled too
Date: Thu, 13 May 2021 11:34:35 +0000
Message-ID: <122810.r658817950@nixpkgs.nixlore.dev>
In-Reply-To: <122810@nixpkgs.nixlore.dev>
References: <122810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122810#pullrequestreview-658817950
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Should be fine from looking at it.

I also thought about enabling the nat module but I was afraid of unexpected side effects as it has lots of other options. So if somebody set some nat suboptions but didn't enable it they would be suddenly used.

Reviewed-by: mohe2015 <mohe2015@users.noreply.github.com>
