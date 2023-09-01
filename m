From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.restinstance: init at 1.3.0
Date: Fri, 01 Sep 2023 09:23:39 +0000
Message-ID: <252734.r1606591702@nixpkgs.nixlore.dev>
In-Reply-To: <252734@nixpkgs.nixlore.dev>
References: <252734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252734#pullrequestreview-1606591702
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are runtime requirements listed in [`requirements.txt`](https://github.com/asyrjasalo/RESTinstance/blob/master/requirements.txt). Can you check which are used and add them to `propagatedBuildInputs`.
