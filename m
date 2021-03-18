From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow-bin_2: fix tensorflow-bin_2 on mac
Date: Thu, 18 Mar 2021 05:44:56 +0000
Message-ID: <116496.c801646412@nixpkgs.nixlore.dev>
In-Reply-To: <116496@nixpkgs.nixlore.dev>
References: <116496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116496#issuecomment-801646412
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @SuperSandro2000. I apologize for it not being cleaner. I was working off an old master before rebasing 285b260f60c3fa9486fc1ebacd92ba0bc555fe4a. It looks like this package is now broken on master (4307699fdbdd687c22548cd5eed381a690edc93f) becase httplib2 has test failures.
