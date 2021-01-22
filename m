From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: init at 4.0.2
Date: Fri, 22 Jan 2021 10:05:27 +0000
Message-ID: <107405.c765293019@nixpkgs.nixlore.dev>
In-Reply-To: <107405@nixpkgs.nixlore.dev>
References: <107405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107405#issuecomment-765293019
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea about GL stack but rule of thumb is: propagate when listed in `Requires` in a pkg-config file, do not propagate if listed in `Requires.private` or there are multiple libraries and only a small subset of them requires the dependency and the libraries are not commonly linked.
