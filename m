From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission leaks memory
Date: Fri, 06 Jan 2023 21:58:39 +0000
Message-ID: <207047.c1374182662@nixpkgs.nixlore.dev>
In-Reply-To: <207047@nixpkgs.nixlore.dev>
References: <207047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207047#issuecomment-1374182662
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While yes, the issue you linked does link to memory leak fixes after transmission 3.00

It's not only memory leaks (which lead to the process being killed by the oom_killer): I noticed at least two different crashes, something than has never happened before 3.0. I would seriously consider downgrading to 2.94 because this version is barely usable.
