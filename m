From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gotify's HTTP framework is in debug mode
Date: Sun, 13 Sep 2020 13:55:45 +0000
Message-ID: <97210.c691674618@nixpkgs.nixlore.dev>
In-Reply-To: <97210@nixpkgs.nixlore.dev>
References: <97210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97210#issuecomment-691674618
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was that we _didn't_ in fact set production mode properly in the ldflags, (I learned that in https://github.com/NixOS/nixpkgs/pull/97856). See fix in https://github.com/NixOS/nixpkgs/pull/97910 .
