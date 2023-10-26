From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uwsgi 2.0.21: python plugin doesn't work
Date: Thu, 26 Oct 2023 13:54:49 +0000
Message-ID: <240391.c1781178313@nixpkgs.nixlore.dev>
In-Reply-To: <240391@nixpkgs.nixlore.dev>
References: <240391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240391#issuecomment-1781178313
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was having unrelated issues with `services.uwsgi` but when trying to solve them I stumbled across this issue and tried using an overlay to add the python plugin as described. However, I found that manually adding it seemed to completely break UWSGI's ability to load python modules (at least when using `services.uwsgi`, I haven't tried using it directly). So, I don't think that would work as a blanket fix for the problem.
