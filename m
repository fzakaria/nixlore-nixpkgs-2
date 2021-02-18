From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 10081 packages disapeared from packages.json
Date: Thu, 18 Feb 2021 19:08:47 +0000
Message-ID: <110348.c781571120@nixpkgs.nixlore.dev>
In-Reply-To: <110348@nixpkgs.nixlore.dev>
References: <110348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110348#issuecomment-781571120
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it must've happened on January 16th so we could use one commit from the 15th and 17th and see if there are suspicious changes in the that json file in between.

Using `git log --pretty=format:'%h %cD %s' --grep "Merge pull request"` we can pick a merge commit from the 15th e.g. 809dc63c16d1b0db8c0c7daf043bc9f81d19d33b and one from the 17th e.g. faed1fc0eb3104ecbe2079a3bb141a46c4e397d2
