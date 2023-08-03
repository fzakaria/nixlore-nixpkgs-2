From: "DCsunset" <DCsunset@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use Globally Defined Python Environment While Inside Qtile
Date: Thu, 03 Aug 2023 00:44:25 +0000
Message-ID: <186243.c1663139918@nixpkgs.nixlore.dev>
In-Reply-To: <186243@nixpkgs.nixlore.dev>
References: <186243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186243#issuecomment-1663139918
X-GitHub-Login: DCsunset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that it's still a problem. I found that the python's path is different in Qtile and tty, thus resulting in different environments. I think you can verify it by running `realpath -e $(which python)`.
