From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add basic phpmyadmin implementation
Date: Tue, 13 Oct 2020 23:34:18 +0000
Message-ID: <100445.c708065494@nixpkgs.nixlore.dev>
In-Reply-To: <100445@nixpkgs.nixlore.dev>
References: <100445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100445#issuecomment-708065494
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple initial thoughts without having given this a thorough review:
- I'm always shocked to see new modules using `httpd` instead of `nginx` - what was your rationale here?
- `phpmyadmin` security can be questionable and updates are **essential** to get out on time; what is your plan and commitment level to this package?
- configuring `phpmyadmin` should usually be pretty customized so can your module adequately satisfy these needs while adding an advantage over the sysadmin installing/configuring `phpmyadmin` on their own without a module?
