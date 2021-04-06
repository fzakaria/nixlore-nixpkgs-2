From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk: 15.0.1-ga -> 16+36
Date: Tue, 06 Apr 2021 23:13:20 +0000
Message-ID: <116717.c814492425@nixpkgs.nixlore.dev>
In-Reply-To: <116717@nixpkgs.nixlore.dev>
References: <116717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116717#issuecomment-814492425
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the JDK itself is an outdated dependency in this scenario, so I'm not sure it's really a new problem if the JDK's dependencies are also outdated.

The JDK in the previous stable NixOS release should see those dependency updates at least for a while, so that would also be an option for users who need it, at least for a short time.

All this being said, I certainly wouldn't reject a PR that gets JDK 16 into nixpkgs only because it also retains JDK 15!  :-)
