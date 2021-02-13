From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakeonlan: init at 0.41
Date: Sat, 13 Feb 2021 18:11:34 +0000
Message-ID: <112962.c778656078@nixpkgs.nixlore.dev>
In-Reply-To: <112962@nixpkgs.nixlore.dev>
References: <112962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112962#issuecomment-778656078
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is one concern. python3Packages.wakeonlan also creates a wakeonlan executable. This could lead to confusion if users installs both in one environment (by accident or on purpose).

There is lib.highPrio for that.
