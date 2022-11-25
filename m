From: "niknetniko" <niknetniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokalize: init at 22.12.3
Date: Fri, 25 Nov 2022 21:30:57 +0000
Message-ID: <202740.c1327893810@nixpkgs.nixlore.dev>
In-Reply-To: <202740@nixpkgs.nixlore.dev>
References: <202740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202740#issuecomment-1327893810
X-GitHub-Login: niknetniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some of the listed [dependencies](https://invent.kde.org/sdk/lokalize/-/blob/master/PACKAGING) for this application are also missing. Does the Application need these dependencies?

Right, I missed these since I only needed gettext to work.

It would be probably best to include all of these, but e.g. `translate-toolkit` doesn't seem to be packaged yet for NixOS, and I'm not familiar with those, so it will take a while to get these included.
