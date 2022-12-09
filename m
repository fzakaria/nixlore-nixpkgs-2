From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypy-boto3-*: init at 1.26.0.post1
Date: Fri, 09 Dec 2022 15:35:49 +0000
Message-ID: <205103.c1344453241@nixpkgs.nixlore.dev>
In-Reply-To: <205103@nixpkgs.nixlore.dev>
References: <205103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205103#issuecomment-1344453241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need packages for your projects the best solution would be to maintain in your repository. Then you have full control over them and we don't mass bump them and break your things.

Also I cannot recommend to replace pip, poetry and npm because nix uses them behind the back and for local development using them is way faster especially if you only want to try things.
