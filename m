From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Mon, 15 Mar 2021 21:52:23 +0000
Message-ID: <116365.c799779298@nixpkgs.nixlore.dev>
In-Reply-To: <116365@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#issuecomment-799779298
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the process: I think it might be easier to update to the different betas one by one.That way its easier to maintain a good version and spot the source of an issue. I used to keep the commits separate as well, since they might be useful later when you want to use git-bisect. In the end whatever works for you is best of course.

Agreed. I started from beta8 because we have already cherry-picked part of beta7, and I will stay at beta8 for a while. When the result of sage-tests become good enough, I will update to beta9, and then beta10, and so on. Thank you for your precious advice!
