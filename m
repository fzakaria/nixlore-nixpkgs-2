From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] plasma5: printer dialog not working
Date: Sun, 18 Oct 2020 19:48:05 +0000
Message-ID: <98536.c711412483@nixpkgs.nixlore.dev>
In-Reply-To: <98536@nixpkgs.nixlore.dev>
References: <98536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98536#issuecomment-711412483
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qtquickcontrols has been deprecated since, 5.12, and qtquickcontrols has been available since 5.7. I'm going to see if there's any regressions with just setting `qtquickcontrols = null;`
