From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-viewer: init at 2.26
Date: Tue, 14 Mar 2023 17:44:34 +0000
Message-ID: <221178.c1468552291@nixpkgs.nixlore.dev>
In-Reply-To: <221178@nixpkgs.nixlore.dev>
References: <221178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221178#issuecomment-1468552291
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think you want this `PYTHONPATH` manipulation, just adding the python deps to `propagatedBuildInputs` doesn't work?
